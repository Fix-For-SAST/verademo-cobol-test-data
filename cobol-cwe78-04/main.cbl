       IDENTIFICATION DIVISION.
       PROGRAM-ID. CWE78-ARG.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 arg-command      PIC X(80) VALUE SPACES.
       01 exec-result      PIC S9(9) COMP VALUE 0.
       01 function-35      PIC 99 COMP VALUE 35.
       01 null-parameter   PIC 99 COMP VALUE 0.

       PROCEDURE DIVISION.

           DISPLAY "Enter command argument:" UPON CRT.

           ACCEPT arg-command
               ON EXCEPTION
                   DISPLAY "Input Error." UPON CRT
                   STOP RUN
               NOT ON EXCEPTION
                   CONTINUE
           END-ACCEPT.

           IF arg-command = SPACES
               DISPLAY "Invalid or Empty Command Argument." UPON CRT
               STOP RUN
           END-IF.

           DISPLAY arg-command UPON COMMAND-LINE.

           CALL X"91" USING exec-result, function-35, null-parameter.

           IF exec-result NOT = 0
               DISPLAY "Execution Failed." UPON CRT
           END-IF.

           STOP RUN.

           

           