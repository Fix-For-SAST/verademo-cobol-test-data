       IDENTIFICATION DIVISION.
       PROGRAM-ID. CWE78-FIXED-FILE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT command-file ASSIGN TO "command.txt"
               ORGANIZATION IS LINE SEQUENTIAL
               FILE STATUS IS ws-file-status.

       DATA DIVISION.
       FILE SECTION.
       FD command-file.
       01 file-command        PIC X(80).

       WORKING-STORAGE SECTION.
       01 command-string      PIC X(80) VALUE SPACES.
       01 exec-result         PIC S9(9) COMP VALUE 0.
       01 function-35         PIC 99 COMP VALUE 35.
       01 null-parameter      PIC 99 COMP VALUE 0.
       01 ws-file-status      PIC XX VALUE "00".
       01 ws-valid-command    PIC X VALUE 'N'.

       PROCEDURE DIVISION.

           OPEN INPUT command-file.

           IF ws-file-status NOT = "00"
               DISPLAY "File Open Error." UPON CRT
               STOP RUN
           END-IF.

           READ command-file INTO command-string
               AT END
                   DISPLAY "File Empty or Read Error." UPON CRT
                   CLOSE command-file
                   STOP RUN
           END-READ.

           IF command-string NOT = SPACES
               MOVE 'Y' TO ws-valid-command
           END-IF.

           IF ws-valid-command = 'Y'
               DISPLAY command-string UPON COMMAND-LINE
               CALL X"91" USING exec-result, function-35, null-parameter

               IF exec-result NOT = 0
                   DISPLAY "Execution Failed." UPON CRT
               END-IF
           ELSE
               DISPLAY "Invalid Command in File." UPON CRT
           END-IF.

           CLOSE command-file.

           STOP RUN.

           

           
           