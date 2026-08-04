#!/usr/bin/python3

# ------------------------------------------------------------------------------
# sfmtasm.py - Simple Science Fair Microcomputer Trainer Assembler
#
# usage: sfmtasm.py [-h] srcPath objPath
#
# positional arguments:
#   srcPath     SFMT source code path
#   objPath     SFMT object code path
#
# options:
#   -h, --help  show this help message and exit


import argparse
from pathlib import Path
import struct


# Initial symbol table

symbols = {
    "ka" : 0, "ao" : 1, "ch" : 2, "cy" : 3,
    "am" : 4, "ma" : 5, "m+" : 6, "m-" : 7, 
    "tia" : 8, "aia" : 9, "tiy" : 10, "aiy" : 11, 
    "cia" : 12, "ciy" : 13, "cal" : 14, "jump" : 15,
    "jmp" : 15,
    "rsto" : 0, "setr" : 1, "rstr" : 2, "nop" : 3,
    "cmpl" : 4, "chng" : 5, "sift" : 6, "ends" : 7, 
    "errs" : 8, "shts" : 9, "lons" : 10, "sund" : 11, 
    "timr" : 12, "dspr" : 13, "dem-" : 14, "dem+" : 15,
    "a" : 10, "b" : 11, "c" : 12, "d" : 13,
    "e" : 14, "f" : 15
}


# ------------------------------------------------------------------------------
# Main entry point

def main():

    # Parse command line

    parser = argparse.ArgumentParser(description="""Simple Science Fair 
    Microcomputer Trainer Assembler.  Assembles SFMT source code to hex.  
    Handles labels and forward references.  Labels must start on column 0 and
    have an optional trailing colon on definition.  All fields are case 
    insensitive and delimited with whitespace.  Mnemomics must not start on 
    column 0.  Operands are assumed to be labels or hex values. Comments start 
    with a semi-colon.""")
    parser.add_argument('srcPath', help='SFMT source code path')
    parser.add_argument('objPath', help='SFMT object code path')
    args = parser.parse_args()
    
    # First pass - sort out symbols
    
    src = open(args.srcPath, "r")
    
    address = 0
    for line in src:
    
        # Strip code from comments
        code = line.split(";")[0];

        # Drop lines without code
        if (len(code) == 0 or code.isspace()):
            continue
        
        fields = code.lower().split()        
        label = None if (code[0].isspace()) else fields.pop(0).split(":")[0]
        mnemonic = fields[0] if (len(fields) > 0) else None
        operand = fields[1] if (len(fields) > 1) else None
            
        if (label):
            symbols[label] = address
            
        address += 1 if (mnemonic is not None) else 0
        
        if (operand is not None):
            address += 2 if ((mnemonic == "jump") or (mnemonic == "jmp")) else 1
            
    src.close()

    # Second pass - generate code

    src = open(args.srcPath, "r")
    obj = open(args.objPath, "w")
    
    obj.write("; Science Fair Microcomputer Trainer\n")
    obj.write(";\n; Program source: %s\n;\n\n" % (args.srcPath))
    
    
    address = 0
    data = 0
        
    for line in src:
    
        # Strip code from comments
        code = line.split(";")[0];

        # Drop lines without code
        if (len(code) == 0 or code.isspace()):
            continue
        
        # Parse line
        fields = code.lower().split()        
        label = None if (code[0].isspace()) else fields.pop(0).split(":")[0]
        mnemonic = fields[0] if (len(fields) > 0) else None
        operand = fields[1] if (len(fields) > 1) else None
        
        # Write out mnemonic if there is one                       
        if (mnemonic is not None):
            address = writeNibble(obj, address, symbols[mnemonic])
        
        # Write out operand if there is one 
        if (operand is not None):
        
            operand = int(symbols.get(operand, operand))
            
            if (mnemonic == "jump" or mnemonic == "jmp"):
                address = writeNibble(obj, address, operand >> 4)

            address = writeNibble(obj, address, operand)

    src.close()
    obj.close()


# ------------------------------------------------------------------------------
# Write a nibble to a file with automatic line wrap every 8 characters

def writeNibble(file, address, nibble):

    file.write("%1X " % (nibble & 15))

    address += 1

    if ((address & 7) == 0):
        file.write("\n")
        
    return address


# ------------------------------------------------------------------------------
# Run the script

main()
