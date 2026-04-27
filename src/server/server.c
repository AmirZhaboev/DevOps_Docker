#include <fcgi_stdio.h>
#include <stdlib.h>

int main(void) {
  while (FCGI_Accept() >= 0) {
    printf("Content-Type: text/html\r\n\r\n");
    printf("<html><body><h1>Hello world!</h1></body></html>");
    fflush(stdout);
  }
  return 0;
}
