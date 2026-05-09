package main 

import "core:os"
import "core:fmt"

main :: proc() {
    fmt.println("Hello World")

    // Prompting the user for input
    buf: [100]byte

    fmt.print("Enter someting")
    os.read(os.stdin, buf[:])
    s := string(buf[:])
    fmt.println("You typed:", s)

    

}