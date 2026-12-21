//
//  ClientCreditStore.swift
//  LeetcodeProblems
//
//  Created by Abhay Curam on 11/28/26.
//

/**
 * Augmented BST TreeNode to allow for the holding of duplicate/multiple keys.
 * We hold a Key and a set of all Values mapping to the same key to track duplicates.
 * Making Value conform to Hashable as a requirement is reasonable for performance,
 * its common to make many types in Swift Hashable and Identifiable to use Swift frameworks anyway.
 */
fileprivate class BSTTreeNode<Key: Comparable, Value: Hashable> {
    var key: Key
    var values = Set<Value>()
    init(key: Key, value: Value) {
        self.key = key
        values.insert(value)
    }
}

/**
 * Just a read-only snapshot record.
 */
public struct BinarySearchTreeRecord<Key: Comparable, Value: Hashable>
{
    public let key: Key
    public let value: Value
    public init(key: Key, value: Value) {
        self.key = key
        self.value = value
    }
}

/**
 * Simple iterator design. Forgot Swift makeIterator() and sequence syntax I devised a rough
 * interace/sketch of my own using common sense.
 */
public struct BinarySearchTreeIterator<Key: Comparable, Value: Hashable>
{
    
    private let root: BSTTreeNode<Key, Value>?
    private let target: BinarySearchTreeRecord<Key, Value>?
    private let direction: BinarySearchTreeIteratorDirection
    
    fileprivate enum BinarySearchTreeIteratorDirection {
        case forward
        case reverse
    }
    
    fileprivate init(_ root: BSTTreeNode<Key, Value>?,
                     _ target: BinarySearchTreeRecord<Key, Value>?,
                     _ direction: BinarySearchTreeIteratorDirection = .forward)
    {
        self.root = root
        self.target = target
        self.direction = direction
    }
    
    public func current() -> BinarySearchTreeRecord<Key, Value>? {
        return nil //STUB
    }
    
    public func getNext() -> BinarySearchTreeRecord<Key, Value>? {
        return nil //STUB
    }
}

/**
 * A BST interface that can hold the multiple of the same "keys", similar to a a C++ <map>
 * A simple interface/class stub with API's below is proposed.
 */
public class BinarySearchTree<Key: Comparable, Value: Hashable> {
    
    private var root: BSTTreeNode<Key, Value>?
    
    public func getValuesForKey(_ key: Key) -> Set<Value>? {
        return nil
    }
    
    public func insertValueForKey(_ key: Key, _ value: Value) {
        
    }
    
    public func removeValueForKey(_ key: Key, _ value: Value) {
        
    }
    
    public func removeValuesForKey(_ key: Key) {
        
    }
    
    public func start() -> BinarySearchTreeIterator<Key, Value>? {
        return BinarySearchTreeIterator(root, nil, .forward)
    }
    
    public func end() -> BinarySearchTreeIterator<Key, Value>? {
        return BinarySearchTreeIterator(root, nil, .reverse)
    }
    
}

/**
 * Space Complexity: This data structure is using O(N) space.
 * In worst case number of clients and credits is 1:1
 */
public class ClientCreditStore
{
    private var clientCreditMap = [String: Int]()
    private var creditClientsMap = BinarySearchTree<Int, String>()
    
    /**
     * Time Complexity: log(N) since in worst case number of clients and credits is 1:1
     * Space Complexity: log(N) for BST insertion.
     */
    public func addClientWithCredit(_ clientID: String, _ credit: Int) {
        if let existingCredit = clientCreditMap[clientID] {
            //remove from BST first.
            creditClientsMap.removeValueForKey(existingCredit, clientID)
        }
        clientCreditMap[clientID] = credit
        creditClientsMap.insertValueForKey(credit, clientID)
    }
    
    /**
     * Time Complexity: log(N) since in worst case number of clients and credits is 1:1
     * Space Complexity: log(N) for BST insertion.
     */
    public func removeClient(_ clientID: String) {
        guard let clientCredit = clientCreditMap[clientID] else { return }
        clientCreditMap[clientID] = nil
        creditClientsMap.removeValueForKey(clientCredit, clientID)
    }
    
    /**
     * Time Complexity: O(1)
     * Space Complexity: O(1)
     */
    public func getCreditForClient(_ clientID: String) -> Int? {
        return clientCreditMap[clientID]
    }
    
    /**
     * Time Complexity: log(N) if the end iterator on the BST is "lazily" set.
     * O(1) if the end iterator is set when tree is modified.
     *
     * Space Complexity: Either O(1) or log(N) for same reason above.
     */
    public func getMaxCreditClient() -> String? {
        return creditClientsMap.end()?.current()?.value
    }
    
    /**
     * Time Complexity: O(N + NlogN) since in worst case number of clients and credits are 1:1
     * Space Complexity: ~O(N)
     *
     * There may be a way to speed up the performance here if we can "augment" the tree as we
     * iterate, but that kinda fights the general purpose "re-balancing" behavior of a BST.
     * It would need some sort of special purpose API for this use case. I chose to keep things simple.
     */
    public func updateAllCredits(_ k: Int) {
        var updatedClientCreditMap = [String : Int]()
        for (key, value) in clientCreditMap {
            updatedClientCreditMap[key] = value + k
        }
        clientCreditMap = updatedClientCreditMap
        
        var updatedCreditClientsMap = BinarySearchTree<Int, String>()
        if let iterator = creditClientsMap.start() {
            while let bstRecord = iterator.getNext() {
                updatedCreditClientsMap.insertValueForKey(bstRecord.key + k, bstRecord.value)
            }
        }
        creditClientsMap = updatedCreditClientsMap
    }
}
