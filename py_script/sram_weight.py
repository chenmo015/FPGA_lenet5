#为了写sram_weight_sim.v而使用的python脚本，基本上就是循环打印没啥技术价值


for i in range(0,32):
    print('dout[',15+i*16,':',16*i,'] <= en[',i,']? mem[',16*i,'+addr[',3+4*i,':',4*i,']] : 0;',sep='')
