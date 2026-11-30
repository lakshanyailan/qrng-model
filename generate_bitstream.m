function bitstream = generate_bitstream(p0,N)
bitstream = [];
    for i = 1:N
         new_value = measure_qubit(p0);
         bitstream = [bitstream, new_value];
    end

end