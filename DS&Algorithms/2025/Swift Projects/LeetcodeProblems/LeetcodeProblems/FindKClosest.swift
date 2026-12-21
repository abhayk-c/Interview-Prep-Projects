//
//  FindKClosest.swift
//  LeetcodeProblems
//
//  Created by Abhay Curam on 12/15/26.
//

class ClosestKSolver {
    func binarySearchForIndexClosestToK(_ k: Int, _ arr: [Int], _ start: Int, _ end: Int) -> Int
    {
        if start > arr.count - 1 { return end }
        if end < 0 { return start }
        if start >= end { return start }
        let mid = start + ((end - start) / 2)
        if arr[mid] < k {
            // move right
            return binarySearchForIndexClosestToK(k, arr, mid+1, end)
        } else if arr[mid] > k {
            // move left
            return binarySearchForIndexClosestToK(k, arr, start, mid-1)
        } else {
            // found target so just return
            return mid
        }
    }
}

