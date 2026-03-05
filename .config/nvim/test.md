###### Packets and Frames
## packets
- piece of data from network layer containing information such as ip header and payload

    ### Header 
    - header contains control information used for routing and delivery
    ### payload
    - payload carries the actual data being transmitted

#### Notable header include:

- Time to Live : sets an expiry timer for the packet to not clog up your network if it never manages to reach a host of escape
- Checksum : This field provides integrity checking for protocols such as TCP/IP. If any data is changed the value will be different than expected and therefore corrupt
- Source Address : It is the Address of sender
- Destination Address : It is the Address of receiver 


# Questions:
1. What is the name for a piece of data when it does have IP addressing information?
-> packet

2. What is the name for a piece of data when it does not have IP addressing information?
-> Frame


###### TCP/IP(Three way handshake)
- Transmission control protocol 
- It is similar to the OSI model but there are only 4 layers so we can say it is the summarized version.

## layers
1. Application 
2. Transport
3. internet 
4. Network Interface

- it is connection-based which means TCP must establish a connection between both a client and a device acting as a server before data is sent 


| Advantages of TCP | Disadvantages of TCP |
| -------------- | --------------- |
| Guarantees the integrity of data | Requires a realiable connection between the two device. If one small chunk of data i snot received, then the entire chunk  of data cannot be used and must be resent |
| capable of synchronising two devices to prevent each other from being flooded with data in the wrong order  | A slow connection can bottleneck another device such as the connection will be reserved on the other device the whole time |
| performs a lot more processes for realibility | TCP is significantly slower then UDP because more work has to be done by the device using this protocol |





#### Crucial headers of TCP packets
1. Source port : This value is the port opened by the sender to send the TCP packet from. This value is chosen randomly (Out of the ports from 0-65535 that aren't already in use at the time)
2. Destination port : This value is he port number that an application or service is running on the remote on the remote host(the one receiving data); for example, a web server running on port 80. Unlike the source port, this value is not chosen at random.
3. Sequence number : When a connection occurs, the first piece of data transmitted is given a random number. 
4. Acknowledgement number : After a piece of data has been given a sequence number the number the next piece of data will have the sequence number +1.
5. Checksum : This value is what gives TCP integrity. A mathematical calculation is made where the output is remembered. When the receiving device performs the mathematical calculation, the data must be corrupt if the different from what was send.
6. Data : This header is where the data, i.e. bytes of a file that is being transmitted, is stored
7. Flag : This header determines how the packet should be handled by either device during the handshake process. Specific flags will determine specific behaviours.




