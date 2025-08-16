.data
first_matrix: 
.word 2, 3              
.word 1, 2, 3           
.word 3, 2, 1           

second_matrix:
.word 3, 2              
.word 1, 2              
.word 2, 1              
.word 1, 2              

result:
.space 64				# Result storage (2x2 matrix + header)

.text
.global _start

_start:
    # Load matrix addresses
    la s1, first_matrix       # s1 = address of first_matrix
    la s2, second_matrix      # s2 = address of second_matrix
    la s6, result             # s6 = address of result

check_dimensions:
    lw s3, 0(s1)              
    lw s4, 4(s1)              
    lw t0, 0(s2)              
    lw s5, 4(s2)              

    bne s4, t0, end           # Check if (ls1 == rows2)

save_result_dimensions:
    sw s3, 0(s6)              # Save result row count
    addi s6, s6, 4
    sw s5, 0(s6)              # Save result col count
    addi s6, s6, 4

multiplication:
    li t3, 1                  # t3 = row_i (1-indexed)
loop_row:
    bgt t3, s3, end_loop_row 
    li t4, 1                  # t4 = col_j (1-indexed)
loop_col:
    bgt t4, s5, end_loop_col  
    li t5, 1                  
    li s9, 0                  
loop_k:
    bgt t5, s4, end_loop_k    
    
    # Load element from first matrix (s1[t3][t5])
    lw t1, 4(s1)              
    addi t0, t3, -1           # Convert to 0-indexed row
    addi t2, t5, -1           # Convert to 0-indexed column
    mul t0, t0, t1            
    add t0, t0, t2            
    slli t0, t0, 2            # Convert to byte offset
    addi t0, t0, 8            
    add t0, s1, t0            # Calculate element address
    lw t6, 0(t0)              # t6 = element from first matrix
    
    # Load element from second matrix (s2[t5][t4])
    lw t1, 4(s2)              
    addi t0, t5, -1           # Convert to 0-indexed row
    addi t2, t4, -1           # Convert to 0-indexed column
    mul t0, t0, t1            
    add t0, t0, t2            
    slli t0, t0, 2            # Convert to byte offset
    addi t0, t0, 8            
    add t0, s2, t0            # Calculate element address
    lw s7, 0(t0)              # s7 = element from second matrix
    
    # Multiply and accumulate
    mul s8, t6, s7            
    add s9, s9, s8            
    addi t5, t5, 1            
    j loop_k

end_loop_k:
    sw s9, 0(s6)              
    addi s6, s6, 4            
    addi t4, t4, 1            
    j loop_col

end_loop_col:
    addi t3, t3, 1            
    j loop_row

end_loop_row:
    li t0, 0xffffffff        
    sw t0, 0(s6)
end:
    j end