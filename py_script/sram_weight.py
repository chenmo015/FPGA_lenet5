#为了写sram_weight_sim.v而使用的python脚本，基本上就是循环打印没啥技术价值


for i in range(0,16):
    print('dout[',15+16*i,':',16*i,']<=mem[16*rd_addr+',i,'];',sep='')
