.model small
.stack 100h
.data
.code
Main proc
     mov bl,'2' 
     mov dl,bl   
     mov ah,2
     int 21h
     mov dl,'2' 
     mov ah,2
     int 21h
     
     mov ah,4ch
     int 21h
    
    
    
    
    
main endp
end main