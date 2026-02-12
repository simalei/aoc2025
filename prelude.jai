#import "Basic";
#import "File";

get_input_as_string :: (filename: string) -> string {
	f := file_open(filename, log_errors = true);
	defer file_close(*f);

	contents, success := read_entire_file(f);
	assert(success);

	return contents;
}
