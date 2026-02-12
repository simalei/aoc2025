// Probably can be optimized
part1 :: (input: string) -> int {
	is_invalid :: (id: string) -> bool {
		if id.count & 1 != 0 then return false;
		first := slice(id, 0, id.count / 2);
		found, second := contains(id, first);
		assert(found);
		return first == second;
	}

	count := 0;
	ranges := split(input, ",");

	for ranges {
		bounds := split(it, "-");
		lower, upper := string_to_int(bounds[0]), string_to_int(bounds[1]);

		for lower..upper {
			if is_invalid(sprint("%", it)) then count += it;
		}
	}

	return count;
}


// Definitely can be optimized
part2 :: (input: string) -> int {
	repeat :: (pattern: string, times: int) -> string {
		b: String_Builder;
		init_string_builder(*b);

		for 1..times {
			append(*b, pattern);
		}

		return builder_to_string(*b);
	}

	is_invalid :: (id: string) -> bool {
		b: String_Builder;
		init_string_builder(*b);
		pattern: string;

		for id {
			append(*b, it);
			length := builder_string_length(*b);
			pattern = builder_to_string(*b, do_reset = false);
			
			if id.count % length != 0 then continue;

			repeated := repeat(pattern, id.count / length);
			if id == repeated && length != id.count then return true;
		}

		return false;
	}
	count := 0;
	ranges := split(input, ",");

	for ranges {
		bounds := split(it, "-");
		lower, upper := string_to_int(bounds[0]), string_to_int(bounds[1]);

		for lower..upper {
			if is_invalid(sprint("%", it)) then count += it;
		}

	}

	return count;
}

main :: () {
	input := get_input_as_string("input.txt");
	print("Part 1 answer: %\n", part1(input));
	print("Part 2 answer: %\n", part2(input));
}

#import "Basic";
#import "String";

#load "prelude.jai";
