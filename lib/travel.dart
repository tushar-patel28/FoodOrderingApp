import 'package:flutter/material.dart';

class travel1 extends StatefulWidget {
  const travel1({Key? key}) : super(key: key);

  @override
  State<travel1> createState() => _travel1State();
}

class _travel1State extends State<travel1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            leading: Icon(Icons.arrow_back),
            backgroundColor: Colors.grey.shade200,
            actions: [
              Icon(Icons.search),
              SizedBox(width: 10),
              Icon(Icons.menu),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Venice'),
              background: ClipRRect(
                  borderRadius: BorderRadius.circular(40),
                  child: Image.asset('images/image4.png', fit: BoxFit.fill)),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, int index) {
                return Stack(
                  children: [
                    Row(
                      children: [
                        SizedBox(width: 30),
                        Expanded(
                          child: Card(
                            elevation: 2,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              width: 100,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(width: 80),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('St mark \nbacilica',
                                          style: TextStyle(
                                              fontSize: 27,
                                              fontWeight: FontWeight.bold)),
                                      Text('sightseeing tour',
                                          style: TextStyle(
                                              fontSize: 17,
                                              color: Colors.grey.shade400)),
                                      Row(
                                        children: [
                                          Icon(Icons.star,
                                              color: Colors.orange.shade200),
                                          Icon(Icons.star,
                                              color: Colors.orange.shade200),
                                          Icon(Icons.star,
                                              color: Colors.orange.shade200),
                                          Icon(Icons.star,
                                              color: Colors.orange.shade200),
                                          Icon(Icons.star,
                                              color: Colors.orange.shade200),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Chip(
                                            backgroundColor:
                                                Colors.teal.shade50,
                                            label: Text(
                                              '9:00 am',
                                              style: TextStyle(
                                                fontSize: 15,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Chip(
                                            backgroundColor:
                                                Colors.teal.shade50,
                                            label: Text('11:00 am'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text('\$30',
                                          style: TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold)),
                                      Text(
                                        'per pax',
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      left: 15,
                      top: 15,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image.asset(
                          'images/image4.png',
                          height: 150,
                          width: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                );
              },
              childCount: 3,
            ),
          ),
        ],
      ),
    );
  }
}
