//
//  FrontMiddleBackQueue.swift
//  LeetcodeProblems
//
//  Created by Abhay Curam on 12/19/26.
//

public class DoubleLinkedListNode<Value: Any>
{
    let value: Value
    var next: DoubleLinkedListNode<Value>?
    weak var prev: DoubleLinkedListNode<Value>?
    
    public init(value: Value, next: DoubleLinkedListNode<Value>? = nil, prev: DoubleLinkedListNode<Value>? = nil) {
        self.value = value
        self.next = next
        self.prev = prev
    }
}

/**
 * This was an insanely tricky and difficult problem. It required us to essentially implement a custom
 * DoubleLinkedList with constant time middle insertion support. This required a custom "counting" tracking algorithm
 * to implement where we keep track of elements on the "left" and "right" and update our mid pointer at the appropriate time.
 * Leetcode called this a Medium but honestly this is BS. It was a Hard+. No way this could really be asked in an interview in my opinion.
 *
 * Time Complexity: All operations are O(1)
 * Space Complexity: The data structure itself used O(N) space, each API is O(1) space complexity.
 */
public class DoubleEndedMiddleQueue<Value: Any>
{
    private var head: DoubleLinkedListNode<Value>?
    private var tail: DoubleLinkedListNode<Value>?
    private var middle: DoubleLinkedListNode<Value>?
    private var count: Int
    private var leftCount: Int
    private var rightCount: Int
    
    public init()
    {
        head = nil
        tail = nil
        middle = nil
        count = 0
        leftCount = 0
        rightCount = 0
    }
    
        
    public func pushFront(_ val: Value)
    {
        if head == nil {
            let newNode = DoubleLinkedListNode(value: val)
            head = newNode
            tail = newNode
            middle = newNode
        } else {
            let newNode = DoubleLinkedListNode(value: val)
            newNode.next = head
            head?.prev = newNode
            head = newNode
        }
                
        count += 1
        if count > 1 {
            leftCount += 1
            updateMiddleAndRebalance()
        }
    }
        
    public func pushMiddle(_ val: Value)
    {
        var expandedRight = false
        if middle == nil {
            let newNode = DoubleLinkedListNode(value: val)
            head = newNode
            tail = newNode
            middle = newNode
        } else {
            if count % 2 == 0 {
                let rightOfMiddle = middle?.next
                let newNode = DoubleLinkedListNode(value: val)
                middle?.next = newNode
                newNode.prev = middle
                if rightOfMiddle != nil {
                    newNode.next = rightOfMiddle
                    rightOfMiddle?.prev = newNode
                } else {
                    // We need to update the tail pointer.
                    tail = newNode
                }
                expandedRight = true
            } else {
                let leftOfMiddle = middle?.prev
                let newNode = DoubleLinkedListNode(value: val)
                newNode.next = middle
                middle?.prev = newNode
                if leftOfMiddle != nil {
                    newNode.prev = leftOfMiddle
                    leftOfMiddle?.next = newNode
                } else {
                    // We need to update the head pointer
                    head = newNode
                }
            }
        }
        
        count += 1
        if count > 1 {
            if expandedRight {
                rightCount += 1
            } else {
                leftCount += 1
            }
            updateMiddleAndRebalance()
        }
    }
        
    public func pushBack(_ val: Value)
    {
        if tail == nil {
            let newNode = DoubleLinkedListNode(value: val)
            tail = newNode
            head = newNode
            middle = newNode
        } else {
            let newNode = DoubleLinkedListNode(value: val)
            newNode.prev = tail
            tail?.next = newNode
            tail = newNode
        }
        
        count += 1
        if count > 1 {
            rightCount += 1
            updateMiddleAndRebalance()
        }
    }
        
    public func popFront() -> Value?
    {
        let front = head
        if head != nil {
            head = head?.next
            if head != nil {
                head?.prev = nil
            } else {
                tail = nil
                middle = nil
            }
        }
        
        if count > 0 {
            count -= 1
        }
        if leftCount > 0 {
            leftCount -= 1
        }
        updateMiddleAndRebalance()
        
        return front?.value
    }
        
    public func popMiddle() -> Value?
    {
        let mid = middle
        if mid != nil {
            let leftOfMid = mid?.prev
            let rightOfMid = mid?.next
            leftOfMid?.next = rightOfMid
            rightOfMid?.prev = leftOfMid
            if head === middle {
                head = rightOfMid
            }
            if tail === middle {
                tail = leftOfMid
            }
            if leftCount == rightCount {
                middle = leftOfMid
                if leftCount > 0 {
                    leftCount -= 1
                }
            } else {
                middle = rightOfMid
                if rightCount > 0 {
                    rightCount -= 1
                }
            }
        }
        
        if count > 0 {
            count -= 1
        }
        
        return mid?.value
    }
        
    public func popBack() -> Value?
    {
        let back = tail
        if tail != nil {
            tail = tail?.prev
            if tail != nil {
                tail?.next = nil
            } else {
                head = nil
                middle = nil
            }
        }
        
        if count > 0 {
            count -= 1
        }
        if rightCount > 0 {
            rightCount -= 1
        }
        updateMiddleAndRebalance()
        
        return back?.value
    }
    
    private func updateMiddleAndRebalance()
    {
        if count == 1 {
            middle = tail
            leftCount = 0
            rightCount = 0
        } else {
            if leftCount > rightCount {
                middle = middle?.prev
                rightCount += 1
                if leftCount > 0 {
                    leftCount -= 1
                }
            } else if rightCount > leftCount + 1 {
                middle = middle?.next
                leftCount += 1
                if rightCount > 0 {
                    rightCount -= 1
                }
            }
        }
    }
    
}

public class FrontMiddleBackQueue {

    private var customDeque: DoubleEndedMiddleQueue<Int>
    
    init() {
        self.customDeque = DoubleEndedMiddleQueue<Int>()
    }
    
    func pushFront(_ val: Int) {
        customDeque.pushFront(val)
    }
    
    func pushMiddle(_ val: Int) {
        customDeque.pushMiddle(val)
    }
    
    func pushBack(_ val: Int) {
        customDeque.pushBack(val)
    }
    
    func popFront() -> Int {
        return customDeque.popFront() ?? -1
    }
    
    func popMiddle() -> Int {
        return customDeque.popMiddle() ?? -1
    }
    
    func popBack() -> Int {
        return customDeque.popBack() ?? -1
    }
}
