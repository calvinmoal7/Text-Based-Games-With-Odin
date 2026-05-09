package main 

import "core:os"
import "core:fmt"
import "core:strconv"


main :: proc() {
    fmt.println("Hello World")

    // Prompting the user for input
    buf: [100]byte

    // fmt.print("Enter someting")
    // os.read(os.stdin, buf[:])
    // s := string(buf[:])
    // fmt.println("You typed:", s)

    // define constant
    GOLD_PIECES :: 900 
    
    // declare variables
    leader: string // last name of leader
    adventurers: int // number of adventurers that begin journey
    killed: int // number of adventurers killed

    // Getting information from the player
    // buf: [100]byte

    // Read in a string

    fmt.print("Enter your last name")
    os.read(os.stdin, buf[:])
    s := string(buf[:]) // convert int to string
    fmt.println("You typed:", s)

    fmt.print("Enter a positive number")
    os.read(os.stdin, buf[:])
    t := string(buf[:])

    // Read in Numbers
    fmt.print("")
    bytes_read, err := os.read(os.stdin, buf[:])
    // if err != nil {
    //     fmt.eprintln("Unable to read from stdin:", err)
    //     os.exit(-1)
    // }

    u := string(buf[:bytes_read - 1])
    n, ok := strconv.parse_int(s)
    if !ok {
        fmt.eprintfln("Not a valid number: %s", s)
        os.exit(-1)
    }

    fmt.printfln("I got a number: %d", n)

    i := 100;

    score := fmt.ctprintfln("The score is: %d", i) // ctprintfln -> cstring (returns a cstring)

}