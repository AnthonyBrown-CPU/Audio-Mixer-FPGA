/*
 ============================================================================
 Name        : Serial_Control.c
 Author      : 
 Version     :
 Copyright   : Your copyright notice
 Description : Hello World in C, Ansi-style
 ============================================================================
 */

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

#include <fcntl.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <unistd.h>

// Main bus; Command FIFO, Ethernet FIFO
#define FPGA_AXI_BASE 0xC0000000
#define FPGA_AXI_SPAN 0x00001000

// lw bus; Command FIFO CSR, Ethernet FIFO CSR
#define FPGA_LW_BASE 	0xff200000
#define FPGA_LW_SPAN	0x00001000

#define TX_FIFO_OFFSET 0x01   // MAIN
#define TX_FIFO_CSR_OFFSET 0x20  // LW

#define RX_FIFO_OFFSET 0x00
#define RX_FIFO_CSR_OFFSET 0x00

//#define Ethernet_FIFO_OUT_OFFSET 0x04 // MAIN
//#define Ethernet_FIFO_CSR_OFFSET 0x20 // LW

//#define Output_Enable_OFFSET 0x40	  // LW

// Busus bases
void *h2p_virtual_base;
void *h2p_lw_virtual_base;

// FIFO Pointers
//volatile unsigned int * Ethernet_FIFO_OUT_ptr = NULL; // uint32_t
//volatile unsigned int * Ethernet_FIFO_CSR_ptr = NULL;

volatile unsigned int * TX_FIFO_ptr = NULL; // uint32_t
volatile unsigned int * TX_FIFO_CSR_ptr = NULL;

volatile unsigned int * RX_FIFO_ptr = NULL; // uint32_t
volatile unsigned int * RX_FIFO_CSR_ptr = NULL;

//volatile unsigned int * Mixer_Output_Enable_ptr = NULL; // uint8_t

int init_fpga_bridge();

// /dev/mem file id
int fd;

int main(void) {
	puts("DE0 Serial Relay Script");

	init_fpga_bridge();

	uint32_t data;

	while(1){
		// Lets start simple---

		uint32_t fill_level = *(RX_FIFO_CSR_ptr);
		if(fill_level > 0){
			data = *(RX_FIFO_ptr); // Get the data
			*(TX_FIFO_ptr) = data;		 // Send the data pack

			printf("Got a char: %c\n", data);
		}
	}

	return EXIT_SUCCESS;
}


int init_fpga_bridge()
{
	printf("Script will hang until FPGA is programmed. Please initalize FPGA now.\n");

	// === get FPGA addresses ==================
	// Open /dev/mem
	if( ( fd = open( "/dev/mem", ( O_RDWR | O_SYNC ) ) ) == -1 ) 	{
		printf( "ERROR: could not open \"/dev/mem\"...\n" );
		return( 1 );
	}
	printf("/dev/mem open\n");

	//============================================
	// get virtual addr that maps to physical
	// for light weight AXI bus
	h2p_lw_virtual_base = mmap( NULL, FPGA_LW_SPAN, ( PROT_READ | PROT_WRITE ), MAP_SHARED, fd, FPGA_LW_BASE );
	if( h2p_lw_virtual_base == MAP_FAILED ) {
		printf( "ERROR: mmap1() failed...\n" );
		close( fd );
		return(1);
	}

	// ===========================================
	// get virtual address for
	// AXI bus addr
	h2p_virtual_base = mmap( NULL, FPGA_AXI_SPAN, ( PROT_READ | PROT_WRITE ), MAP_SHARED, fd, FPGA_AXI_BASE);
	if( h2p_virtual_base == MAP_FAILED ) {
		printf( "ERROR: mmap3() failed...\n" );
		close( fd );
		return(1);
	}

	// Map all pointers to respective positions in memory
	//Ethernet_FIFO_OUT_ptr = 	(unsigned int *)(h2p_virtual_base + Ethernet_FIFO_OUT_OFFSET);
	//Ethernet_FIFO_CSR_ptr = 	(unsigned int *)(h2p_lw_virtual_base + Ethernet_FIFO_CSR_OFFSET);

	TX_FIFO_ptr = 	  (unsigned int *)(h2p_virtual_base + TX_FIFO_OFFSET); // uint8_t
	TX_FIFO_CSR_ptr = (unsigned int *)(h2p_lw_virtual_base + TX_FIFO_CSR_OFFSET); // uint32_t

	RX_FIFO_ptr = 	  (unsigned int *)(h2p_virtual_base + RX_FIFO_OFFSET); // uint8_t
	RX_FIFO_CSR_ptr = (unsigned int *)(h2p_lw_virtual_base + RX_FIFO_CSR_OFFSET); // uint32_t

	puts("FPGA Bridge Established.");
	return(0);
}
