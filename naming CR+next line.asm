.model small
.stack 100h
.data
.code
Main proc
     mov dl,'A' 
     mov ah,2
     int 21h   
     
     mov dl,13 
     mov ah,2
     int 21h
     
     mov dl,10 
     mov ah,2
     int 21h
     
     mov dl,'S' 
     mov ah,2
     int 21h 
     
     mov dl,13 
     mov ah,2
     int 21h
     
     mov dl,10 
     mov ah,2
     int 21h
     
     mov dl,'A' 
     mov ah,2
     int 21h   
     
     mov dl,13 
     mov ah,2
     int 21h
     
     mov dl,10 
     mov ah,2
     int 21h
     
     mov dl,'D' 
     mov ah,2
     int 21h  
     
     mov ah,4ch
     int 21h
    
    
    
    
    
main endp
end main