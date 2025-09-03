<?php 
function bubbleSort($arr) {
    $n = count($arr);
    for ($i = 0; $i < $n; $i++) {
        for ($j = 0; $j < $n - $i - 1; $j++) {
            if ($arr[$j] > $arr[$j + 1]) { // urut ASC
                $temp = $arr[$j];
                $arr[$j] = $arr[$j + 1];
                $arr[$j + 1] = $temp;
            }
        }
    }
    return $arr;
}

// minta input dari user
$input = readline("Masukkan angka dipisahkan dengan koma: ");
// contoh input: 5,1,8,3

// ubah string jadi array integer
$arr = array_map('intval', explode(',', $input));

$sorted = bubbleSort($arr);

echo "Hasil sorting: " . implode(", ", $sorted) . PHP_EOL;
