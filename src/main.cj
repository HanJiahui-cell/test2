package test2

import std.collection.*
import std.convert.*
import std.regex.*

main(): Int64 {
    // 1. 获取输入字符串（readln 返回 String）
    let s = readln()
    
    if (s == "[]" || s == "[[]]") {
        println("[]")
        return 0
    }

    // 2. 手动解析：提取所有数字并两两配对为区间
    let intervals = ArrayList<Array<Int64>>()
    let nums = ArrayList<Int64>()

    // 使用正则全局提取数字，无需捕获组
    let numPattern = Regex("\\d+")
    for (m in numPattern.findAll(s)) {
        nums.add(Int64.parse(m.matchString(0)))
    }

    // 两两组成区间
    let m = nums.size
    for (k in 0..(m / 2)) {
        let a = nums[2 * k]
        let b = nums[2 * k + 1]
        intervals.add([a, b])
    }

    if (intervals.size == 0) {
        println("[]")
        return 0
    }

    // 3. 排序区间：按 start 升序
    // 仓颉中 Array 排序可使用 sortBy
    let sortedIntervals = intervals.toArray()
    bubbleSort(sortedIntervals) // 依据题目环境，若无内置 sort 可通过冒泡或快速排序实现

    // 4. 合并区间
    let merged = ArrayList<Array<Int64>>()
    merged.add(sortedIntervals[0])

    for (i in 1..sortedIntervals.size) { // 使用 Range 语法进行迭代 [1][3]
        let current = sortedIntervals[i]
        let lastInMerged = merged[merged.size - 1]
        
        if (current[0] <= lastInMerged[1]) {
            // 有重叠，合并：更新结束位置
            if (current[1] > lastInMerged[1]) {
                lastInMerged[1] = current[1]
            }
        } else {
            // 无重叠，直接添加
            merged.add(current)
        }
    }

    // 5. 格式化输出字符串
    let resultStrings = ArrayList<String>()
    for (item in merged) {
        resultStrings.add("[${item[0]},${item[1]}]")
    }
    
    // 使用 String.join 连接所有区间字符串 [2]
    let output = "[" + String.join(resultStrings.toArray(), delimiter: ",") + "]"
    println(output)

    return 0
}

// 辅助排序函数
func bubbleSort(arr: Array<Array<Int64>>) {
    let n = arr.size
    for (i in 0..n) {
        for (j in 0..(n - i - 1)) {
            if (arr[j][0] > arr[j + 1][0]) {
                let temp = arr[j]
                arr[j] = arr[j + 1]
                arr[j + 1] = temp
            }
        }
    }
}
