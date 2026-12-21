//
//  FindKClosest.swift
//  LeetcodeProblems
//
//  Created by Abhay Curam on 12/15/26.
//

class ClosestKSolver {
    
    /**
     * This is a sliding window approach that takes O(N) time in the worst case and O(N) space in the worst
     * case if K is equal to N.
     *
     * There is an algorithm that can improve the runtime to logN + K taking advantage of binary search.
     */
    func findClosestElements(_ arr: [Int], _ k: Int, _ x: Int) -> [Int] {
            var leftIndex = 0
            var rightIndex = k - 1
            for seekIndex in k..<arr.count {
                let left = arr[leftIndex]
                let right = arr[rightIndex]
                let current = arr[seekIndex]
                if (abs(current - x) < abs(right - x)) || (abs(current - x) < abs(left - x)) {
                    //slide the window
                    leftIndex += 1
                    rightIndex = seekIndex
                } else if current == right && current == left {
                    //For duplicates we need to keep sliding the window.
                    leftIndex += 1
                    rightIndex = seekIndex
                }
                else {
                    break
                }
            }

            return Array(arr[leftIndex...rightIndex])
        }
}

