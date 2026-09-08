在A7系列开发板上用verilog搭了一个CNN加速器，网络模型采用最简单的lenet5
由于个人需要，这里没有用到ZYNQ，没有使用vitis和C搭建，而是纯verilog手搭
性能不咋地，只有16的并行度，但是确实能用
为了容易用硬件实现，这里对网络模型做了一些调整，核心思想是把所有的层输出通道都调成了16
<img width="1343" height="417" alt="image" src="https://github.com/user-attachments/assets/9de67ace-73bf-4669-a29c-a5d38792e3d5" />
采用单引擎结构，速度受限，主要考虑到资源占用的问题
![Uploading image.png…]()
