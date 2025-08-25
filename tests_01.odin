package test

import "core:fmt"
import p_list "python_list_functions"
print :: fmt.println

main :: proc() {
    print(is_cyclically_sorted_01([]int{9, 1, 2, 3, 4, 5, 6, 7 ,8}))
    print(is_cyclically_sorted_01([]int{9, 1, 2, 3, 5, 4, 6, 7 ,8}))
    // OUTPUT:
    // true
    // false
}

// simple, 'first way I thought of' solution
// Average Time in Debug Build:      3200 ns
// Average Time in Optimized Build:  1199 ns
is_cyclically_sorted_00 :: proc(l: []int) -> bool {
    local_array := make([dynamic]int)
    defer delete(local_array)

    for val in l {
        append(&local_array, val)
    }

    sorted_array := make([dynamic]int)
    defer delete(sorted_array)

    for val in l {
        append(&sorted_array, val)
    }
    p_list.sort(sorted_array[:])
    
    for _ in 0 ..< len(l) {
        p_list.rotate_right(&local_array)
        if slice_compare(local_array[:], sorted_array[:]) {
            return true
        }
    }
    return false
}


// better, more efficient solution
// Average Time in Debug Build:      100 ns
// Average Time in Optimized Build:   20 ns
is_cyclically_sorted_01 :: proc(l: []int) -> bool {
    count := 0
    for i in 0 ..< len(l) - 1 {
        if l[i + 1] <= l[i] {
            count += 1
            if count > 1 { return false }
        }
    }
    return count == 1
}
