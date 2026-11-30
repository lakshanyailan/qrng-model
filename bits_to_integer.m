function number = bits_to_integer(bitstream, N)
    position = 1;
    found = false;

    while found == false
        chunk = bitstream(position : position + N - 1);
        chunk_str = num2str(chunk);
        chunk_str = strrep(chunk_str, ' ', '');
        candidate = bin2dec(chunk_str);

        if candidate >= 1 && candidate <= 1000000
            number = candidate;
            found = true;
        else
            position = position + N;
        end
    end
end