package main

import "core:fmt"
import "core:image/jpeg"
import "core:os"

main :: proc() {

	file_path :: "HLL62A_XwAAVB2z.jpeg"
	exit_program :: 0

	image_jpeg_data, error_jpeg_data := jpeg.load_from_file(file_path)

	if error_jpeg_data == nil {
		fmt.println("Não foi possivel ler o arquivo: ", error_jpeg_data)
		os.exit(exit_program)
	}

	defer jpeg.destroy(image_jpeg_data)

	fmt.println(image_jpeg_data)
}
