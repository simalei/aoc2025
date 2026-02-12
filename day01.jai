#import "Basic";
#import "String";

#load "prelude.jai";

part1 :: (contents: string) -> int {
	lines := split(contents, "\n");
	dial := 50;
	count := 0;

	for lines {
		if !it then break;
		delta := parse_int(*slice(it, 1, it.count - 1)) % 100;

		if it[0] == {
			case #char "L"; dial -= delta;
			case #char "R"; dial += delta;
		}
		if dial <= 0 then dial += 100;
		if dial >= 100 then dial -= 100;	
		if dial == 0 then count += 1;
	}
	return count;
}

part2 :: (contents: string) -> int {	
	lines := split(contents, "\n");
	dial := 50;
	count := 0;

	for lines {
		if !it then break;
		rotation := parse_int(*slice(it, 1, it.count - 1));
		
		delta := rotation % 100;
		turns := parse_int(*slice(it, 1, it.count - 1)) / 100;
		count += turns;
		
		if it[0] == {
			case #char "L"; {
				if dial - delta < 0 && dial != 0 then count += 1;
				dial -= delta;
			}
			case #char "R"; {
				if dial + delta > 100 && dial != 100 then count += 1;
				dial += delta;
			}
		}
		if dial <= 0 then dial += 100;
		if dial >= 100 then dial -= 100;
		if dial == 0 then count += 1;
	}

	return count;
}

main :: () {
	contents := get_input_as_string("input.txt");
	print("Part 1 answer: %\n", part1(contents));
	print("Part 2 answer: %\n", part2(contents));
}
