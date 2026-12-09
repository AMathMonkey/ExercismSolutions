/**
* Your implementation of the Diamond exercise
*/
component {
	base = asc('A');
	
	/**
	* @returns an array of strings forming the diamond of A upto letter
	*/
	array function rows(letter) {
		var max = asc(letter) - base;
		var result = arrayNew(1);
		for (rowNum = 0; rowNum <= max; rowNum++) result.append(getRow(rowNum, max));
		return result.merge(result.len() > 1 ? result.slice(1, result.len() - 1).reverse() : arrayNew(1));
	}

	string function getRow(rowNum, max) {
		var r = '';
		for (i = 0; i <= max; i++) {
			r &= i == rowNum ? chr(i + base) : ' ';
		}
		return (r.len() > 1 ? r.right(r.len() - 1) : '').reverse() & r;
	}
	
}
