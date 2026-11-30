       IDENTIFICATION DIVISION.
       PROGRAM-ID. CWE78-DIRECT-INPUT.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 command-string      PIC X(80) VALUE SPACES.
       01 exec-result         PIC X COMP-X VALUE 0.
       01 function-35         PIC 99 COMP VALUE 35.
       01 null-parameter      PIC 99 COMP VALUE 0.
       01 ws-valid-input      PIC X VALUE 'N'.

       PROCEDURE DIVISION.
           DISPLAY SPACES UPON CRT.

           ACCEPT command-string
               ON EXCEPTION
                   DISPLAY "Input Error." UPON CRT
                   STOP RUN
               NOT ON EXCEPTION
                   CONTINUE
           END-ACCEPT.

           IF command-string NOT = SPACES
               MOVE 'Y' TO ws-valid-input
           END-IF.

           IF ws-valid-input = 'Y'

               DISPLAY command-string UPON COMMAND-LINE

               CALL X"91" USING exec-result, function-35, null-parameter

               IF exec-result NOT = 0
                   DISPLAY "Execution Failed." UPON CRT
               END-IF

           ELSE
               DISPLAY "Invalid or Empty Command Input." UPON CRT
           END-IF.

           STOP RUN.

           

           