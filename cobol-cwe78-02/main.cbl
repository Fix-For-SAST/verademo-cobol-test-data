       IDENTIFICATION DIVISION.
       PROGRAM-ID. CWE78-CONCAT.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 base-command     PIC X(40) VALUE "ls ".
       01 user-input       PIC X(40) VALUE SPACES.
       01 command-string   PIC X(80) VALUE SPACES.
       01 exec-result      PIC X COMP-X VALUE 0.
       01 function-35      PIC 99 COMP VALUE 35.
       01 null-parameter   PIC 99 COMP VALUE 0.
       01 ws-valid-input   PIC X VALUE 'N'.

       PROCEDURE DIVISION.

           DISPLAY "Enter directory:".

           ACCEPT user-input
               ON EXCEPTION
                   DISPLAY "Input Error." UPON CRT
                   STOP RUN
               NOT ON EXCEPTION
                   CONTINUE
           END-ACCEPT.

           IF user-input NOT = SPACES
               MOVE 'Y' TO ws-valid-input
           END-IF.

           IF ws-valid-input = 'Y'

               STRING base-command DELIMITED BY SIZE
                      user-input DELIMITED BY SIZE
                      INTO command-string

               DISPLAY command-string UPON COMMAND-LINE
               
               CALL X"91" USING exec-result, function-35, null-parameter

               IF exec-result NOT = 0
                   DISPLAY "Execution Failed." UPON CRT
               END-IF

           ELSE
               DISPLAY "Invalid or Empty Input." UPON CRT
           END-IF.

           STOP RUN.

           

           