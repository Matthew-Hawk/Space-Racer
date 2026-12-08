import SpriteKit

private enum Body {
    static let ship: UInt32 = 1
    static let shot: UInt32 = 2
    static let scout: UInt32 = 4
}

final class GameScene: SKScene, SKPhysicsContactDelegate {
    private(set) var run = GameSession()
    var onChange: ((GameSession) -> Void)?
    private let field = SKNode()
    private var stars: [SKSpriteNode] = []
    private var ship = SKNode()
    private var previousTime: Double?
    private var shotTime = 0.0
    private var waveTime = 0.0
    private var finger: UITouch?
    private var lastX: CGFloat = 0
    private var wave = 0
    private let ice = UIColor(red: 0.13, green: 0.90, blue: 1, alpha: 1)
    private let rose = UIColor(red: 1, green: 0.31, blue: 0.53, alpha: 1)

    override func didMove(to view: SKView) {
        guard field.parent == nil else { return }
        backgroundColor = UIColor(red: 0.022, green: 0.032, blue: 0.075, alpha: 1)
        physicsWorld.gravity = .zero
        physicsWorld.contactDelegate = self
        addChild(field)
        for i in 0..<64 {
            let star = SKSpriteNode(color: i.isMultiple(of: 5) ? ice : .white,
                                    size: CGSize(width: 1.5, height: i.isMultiple(of: 5) ? 4 : 2))
            star.alpha = CGFloat.random(in: 0.18...0.68)
            star.position = CGPoint(x: .random(in: 0...size.width), y: .random(in: 0...size.height))
            addChild(star)
            stars.append(star)
        }
    }

    func start() {
        field.removeAllChildren()
        run.start()
        previousTime = nil
        shotTime = 0
        waveTime = 0.4
        wave = 0
        finger = nil
        ship = sprite(rows: ["....I....","....I....","...ICI...","...ICI...","I..III..I","IIICCCIII","IIIIIIIII","I..G.G..I","...G.G..."], accent: ice)
        ship.position = CGPoint(x: size.width / 2, y: max(54, size.height * 0.17))
        body(ship, size: CGSize(width: 17, height: 21), category: Body.ship, contacts: Body.scout)
        field.addChild(ship)
        physicsWorld.speed = 1
        onChange?(run)
    }

    func pauseRun() { run.pause(); freeze(); onChange?(run) }
    func resumeRun() {
        guard run.phase == .paused else { return }
        run.resume()
        previousTime = nil
        physicsWorld.speed = 1
        onChange?(run)
    }

    private func freeze() {
        previousTime = nil
        finger = nil
        physicsWorld.speed = 0
    }

    private func sprite(rows: [String], accent: UIColor) -> SKNode {
        let node = SKNode()
        for (row, line) in rows.enumerated() {
            for (column, pixel) in line.enumerated() where pixel != "." {
                let tile = SKSpriteNode(color: pixel == "C" ? .white : pixel == "G" ? .orange : accent,
                                        size: CGSize(width: 4, height: 4))
                tile.position = CGPoint(x: (CGFloat(column) - CGFloat(line.count - 1) / 2) * 4,
                                        y: (CGFloat(rows.count - 1) / 2 - CGFloat(row)) * 4)
                node.addChild(tile)
            }
        }
        return node
    }

    private func body(_ node: SKNode, size: CGSize, category: UInt32, contacts: UInt32) {
        let b = SKPhysicsBody(rectangleOf: size)
        b.categoryBitMask = category
        b.contactTestBitMask = contacts
        b.collisionBitMask = 0
        b.linearDamping = 0
        b.allowsRotation = false
        node.physicsBody = b
    }

    override func update(_ currentTime: TimeInterval) {
        guard run.phase == .playing || run.phase == .ready else { return }
        let dt = min(1.0 / 20, max(0, currentTime - (previousTime ?? currentTime)))
        previousTime = currentTime
        for (i, star) in stars.enumerated() {
            star.position.y -= CGFloat(28 + i % 4 * 32) * dt
            if star.position.y < 0 { star.position.y = size.height }
        }
        guard run.phase == .playing else { return }
        run.advance(dt)
        ship.alpha = run.protection > 0 ? 0.52 : 1
        shotTime -= dt
        waveTime -= dt
        if shotTime <= 0 {
            let shot = SKSpriteNode(color: .yellow, size: CGSize(width: 4, height: 14))
            shot.position = CGPoint(x: ship.position.x, y: ship.position.y + 24)
            body(shot, size: shot.size, category: Body.shot, contacts: Body.scout)
            shot.physicsBody?.usesPreciseCollisionDetection = true
            field.addChild(shot)
            shot.physicsBody?.velocity.dy = Balance.shotSpeed
            shotTime += Balance.shotInterval
        }
        if waveTime <= 0 { spawn(); waveTime += Balance.formationInterval }
        for node in field.children where node.position.y < -60 || node.position.y > size.height + 100 {
            remove(node)
        }
    }

    private func spawn() {
        let direction: CGFloat = wave.isMultiple(of: 2) ? 1 : -1
        wave += 1
        let center = (wave == 1 ? 0.5 : CGFloat.random(in: 0.29...0.71)) * size.width
        for i in -1...1 {
            let scout = sprite(rows: ["I.....I","II...II",".IIIII.","IICCCII","..III..","..I.I.."], accent: rose)
            let id = UUID()
            scout.name = id.uuidString
            scout.position = CGPoint(x: center + CGFloat(i) * size.width * 0.15,
                                     y: size.height + 22 + CGFloat(abs(i)) * 24)
            body(scout, size: CGSize(width: 23, height: 18), category: Body.scout, contacts: Body.ship | Body.shot)
            field.addChild(scout)
            scout.physicsBody?.velocity = CGVector(dx: direction * 13, dy: -Balance.scoutSpeed)
            run.register(id)
        }
    }

    private func remove(_ node: SKNode) {
        if let name = node.name, let id = UUID(uuidString: name) { run.retire(id) }
        node.removeFromParent()
    }

    func didBegin(_ contact: SKPhysicsContact) {
        guard run.phase == .playing else { return }
        let enemy = contact.bodyA.categoryBitMask == Body.scout ? contact.bodyA : contact.bodyB
        let other = enemy === contact.bodyA ? contact.bodyB : contact.bodyA
        guard let scout = enemy.node, scout.parent === field, let node = other.node, node.parent === field else { return }
        if other.categoryBitMask == Body.shot, let name = scout.name, let id = UUID(uuidString: name) {
            run.destroy(id)
            node.removeFromParent()
        } else if other.categoryBitMask == Body.ship {
            run.hit()
            if run.phase == .lost { ship.isHidden = true; freeze() }
        }
        remove(scout)
        onChange?(run)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard run.phase == .playing, finger == nil, let touch = touches.first else { return }
        finger = touch
        lastX = touch.location(in: self).x
    }
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let finger, touches.contains(finger), run.phase == .playing else { return }
        let x = finger.location(in: self).x
        ship.position.x = min(size.width - 18, max(18, ship.position.x + (x - lastX) * Balance.sensitivity))
        lastX = x
    }
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        if let finger, touches.contains(finger) { self.finger = nil }
    }
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        touchesEnded(touches, with: event)
    }
}
