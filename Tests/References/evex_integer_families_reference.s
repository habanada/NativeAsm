.intel_syntax noprefix
.text
evex_1470:
  {evex} vpandd xmm17, xmm18, xmm31
evex_1471:
  {evex} vpandd xmm17{k1}, xmm18, xmm31
evex_1472:
  {evex} vpandd xmm17{k7}{z}, xmm18, xmm31
evex_1473:
  {evex} vpandd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1474:
  {evex} vpandd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1475:
  {evex} vpandd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1476:
  {evex} vpandd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1477:
  {evex} vpandd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1478:
  {evex} vpandd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1479:
  {evex} vpandd ymm17, ymm18, ymm31
evex_1480:
  {evex} vpandd ymm17{k1}, ymm18, ymm31
evex_1481:
  {evex} vpandd ymm17{k7}{z}, ymm18, ymm31
evex_1482:
  {evex} vpandd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1483:
  {evex} vpandd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1484:
  {evex} vpandd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1485:
  {evex} vpandd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1486:
  {evex} vpandd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1487:
  {evex} vpandd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1488:
  {evex} vpandd zmm17, zmm18, zmm31
evex_1489:
  {evex} vpandd zmm17{k1}, zmm18, zmm31
evex_1490:
  {evex} vpandd zmm17{k7}{z}, zmm18, zmm31
evex_1491:
  {evex} vpandd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1492:
  {evex} vpandd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1493:
  {evex} vpandd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1494:
  {evex} vpandd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1495:
  {evex} vpandd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1496:
  {evex} vpandd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1497:
  {evex} vpandq xmm17, xmm18, xmm31
evex_1498:
  {evex} vpandq xmm17{k1}, xmm18, xmm31
evex_1499:
  {evex} vpandq xmm17{k7}{z}, xmm18, xmm31
evex_1500:
  {evex} vpandq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1501:
  {evex} vpandq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1502:
  {evex} vpandq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1503:
  {evex} vpandq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1504:
  {evex} vpandq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1505:
  {evex} vpandq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1506:
  {evex} vpandq ymm17, ymm18, ymm31
evex_1507:
  {evex} vpandq ymm17{k1}, ymm18, ymm31
evex_1508:
  {evex} vpandq ymm17{k7}{z}, ymm18, ymm31
evex_1509:
  {evex} vpandq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1510:
  {evex} vpandq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1511:
  {evex} vpandq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1512:
  {evex} vpandq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1513:
  {evex} vpandq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1514:
  {evex} vpandq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1515:
  {evex} vpandq zmm17, zmm18, zmm31
evex_1516:
  {evex} vpandq zmm17{k1}, zmm18, zmm31
evex_1517:
  {evex} vpandq zmm17{k7}{z}, zmm18, zmm31
evex_1518:
  {evex} vpandq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1519:
  {evex} vpandq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1520:
  {evex} vpandq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1521:
  {evex} vpandq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1522:
  {evex} vpandq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1523:
  {evex} vpandq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1524:
  {evex} vpandnd xmm17, xmm18, xmm31
evex_1525:
  {evex} vpandnd xmm17{k1}, xmm18, xmm31
evex_1526:
  {evex} vpandnd xmm17{k7}{z}, xmm18, xmm31
evex_1527:
  {evex} vpandnd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1528:
  {evex} vpandnd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1529:
  {evex} vpandnd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1530:
  {evex} vpandnd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1531:
  {evex} vpandnd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1532:
  {evex} vpandnd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1533:
  {evex} vpandnd ymm17, ymm18, ymm31
evex_1534:
  {evex} vpandnd ymm17{k1}, ymm18, ymm31
evex_1535:
  {evex} vpandnd ymm17{k7}{z}, ymm18, ymm31
evex_1536:
  {evex} vpandnd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1537:
  {evex} vpandnd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1538:
  {evex} vpandnd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1539:
  {evex} vpandnd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1540:
  {evex} vpandnd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1541:
  {evex} vpandnd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1542:
  {evex} vpandnd zmm17, zmm18, zmm31
evex_1543:
  {evex} vpandnd zmm17{k1}, zmm18, zmm31
evex_1544:
  {evex} vpandnd zmm17{k7}{z}, zmm18, zmm31
evex_1545:
  {evex} vpandnd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1546:
  {evex} vpandnd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1547:
  {evex} vpandnd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1548:
  {evex} vpandnd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1549:
  {evex} vpandnd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1550:
  {evex} vpandnd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1551:
  {evex} vpandnq xmm17, xmm18, xmm31
evex_1552:
  {evex} vpandnq xmm17{k1}, xmm18, xmm31
evex_1553:
  {evex} vpandnq xmm17{k7}{z}, xmm18, xmm31
evex_1554:
  {evex} vpandnq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1555:
  {evex} vpandnq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1556:
  {evex} vpandnq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1557:
  {evex} vpandnq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1558:
  {evex} vpandnq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1559:
  {evex} vpandnq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1560:
  {evex} vpandnq ymm17, ymm18, ymm31
evex_1561:
  {evex} vpandnq ymm17{k1}, ymm18, ymm31
evex_1562:
  {evex} vpandnq ymm17{k7}{z}, ymm18, ymm31
evex_1563:
  {evex} vpandnq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1564:
  {evex} vpandnq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1565:
  {evex} vpandnq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1566:
  {evex} vpandnq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1567:
  {evex} vpandnq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1568:
  {evex} vpandnq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1569:
  {evex} vpandnq zmm17, zmm18, zmm31
evex_1570:
  {evex} vpandnq zmm17{k1}, zmm18, zmm31
evex_1571:
  {evex} vpandnq zmm17{k7}{z}, zmm18, zmm31
evex_1572:
  {evex} vpandnq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1573:
  {evex} vpandnq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1574:
  {evex} vpandnq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1575:
  {evex} vpandnq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1576:
  {evex} vpandnq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1577:
  {evex} vpandnq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1578:
  {evex} vpord xmm17, xmm18, xmm31
evex_1579:
  {evex} vpord xmm17{k1}, xmm18, xmm31
evex_1580:
  {evex} vpord xmm17{k7}{z}, xmm18, xmm31
evex_1581:
  {evex} vpord xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1582:
  {evex} vpord xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1583:
  {evex} vpord xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1584:
  {evex} vpord xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1585:
  {evex} vpord xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1586:
  {evex} vpord xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1587:
  {evex} vpord ymm17, ymm18, ymm31
evex_1588:
  {evex} vpord ymm17{k1}, ymm18, ymm31
evex_1589:
  {evex} vpord ymm17{k7}{z}, ymm18, ymm31
evex_1590:
  {evex} vpord ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1591:
  {evex} vpord ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1592:
  {evex} vpord ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1593:
  {evex} vpord ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1594:
  {evex} vpord ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1595:
  {evex} vpord ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1596:
  {evex} vpord zmm17, zmm18, zmm31
evex_1597:
  {evex} vpord zmm17{k1}, zmm18, zmm31
evex_1598:
  {evex} vpord zmm17{k7}{z}, zmm18, zmm31
evex_1599:
  {evex} vpord zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1600:
  {evex} vpord zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1601:
  {evex} vpord zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1602:
  {evex} vpord zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1603:
  {evex} vpord zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1604:
  {evex} vpord zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1605:
  {evex} vporq xmm17, xmm18, xmm31
evex_1606:
  {evex} vporq xmm17{k1}, xmm18, xmm31
evex_1607:
  {evex} vporq xmm17{k7}{z}, xmm18, xmm31
evex_1608:
  {evex} vporq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1609:
  {evex} vporq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1610:
  {evex} vporq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1611:
  {evex} vporq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1612:
  {evex} vporq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1613:
  {evex} vporq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1614:
  {evex} vporq ymm17, ymm18, ymm31
evex_1615:
  {evex} vporq ymm17{k1}, ymm18, ymm31
evex_1616:
  {evex} vporq ymm17{k7}{z}, ymm18, ymm31
evex_1617:
  {evex} vporq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1618:
  {evex} vporq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1619:
  {evex} vporq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1620:
  {evex} vporq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1621:
  {evex} vporq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1622:
  {evex} vporq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1623:
  {evex} vporq zmm17, zmm18, zmm31
evex_1624:
  {evex} vporq zmm17{k1}, zmm18, zmm31
evex_1625:
  {evex} vporq zmm17{k7}{z}, zmm18, zmm31
evex_1626:
  {evex} vporq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1627:
  {evex} vporq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1628:
  {evex} vporq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1629:
  {evex} vporq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1630:
  {evex} vporq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1631:
  {evex} vporq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1632:
  {evex} vpminsd xmm17, xmm18, xmm31
evex_1633:
  {evex} vpminsd xmm17{k1}, xmm18, xmm31
evex_1634:
  {evex} vpminsd xmm17{k7}{z}, xmm18, xmm31
evex_1635:
  {evex} vpminsd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1636:
  {evex} vpminsd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1637:
  {evex} vpminsd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1638:
  {evex} vpminsd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1639:
  {evex} vpminsd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1640:
  {evex} vpminsd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1641:
  {evex} vpminsd ymm17, ymm18, ymm31
evex_1642:
  {evex} vpminsd ymm17{k1}, ymm18, ymm31
evex_1643:
  {evex} vpminsd ymm17{k7}{z}, ymm18, ymm31
evex_1644:
  {evex} vpminsd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1645:
  {evex} vpminsd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1646:
  {evex} vpminsd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1647:
  {evex} vpminsd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1648:
  {evex} vpminsd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1649:
  {evex} vpminsd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1650:
  {evex} vpminsd zmm17, zmm18, zmm31
evex_1651:
  {evex} vpminsd zmm17{k1}, zmm18, zmm31
evex_1652:
  {evex} vpminsd zmm17{k7}{z}, zmm18, zmm31
evex_1653:
  {evex} vpminsd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1654:
  {evex} vpminsd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1655:
  {evex} vpminsd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1656:
  {evex} vpminsd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1657:
  {evex} vpminsd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1658:
  {evex} vpminsd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1659:
  {evex} vpminsq xmm17, xmm18, xmm31
evex_1660:
  {evex} vpminsq xmm17{k1}, xmm18, xmm31
evex_1661:
  {evex} vpminsq xmm17{k7}{z}, xmm18, xmm31
evex_1662:
  {evex} vpminsq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1663:
  {evex} vpminsq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1664:
  {evex} vpminsq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1665:
  {evex} vpminsq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1666:
  {evex} vpminsq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1667:
  {evex} vpminsq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1668:
  {evex} vpminsq ymm17, ymm18, ymm31
evex_1669:
  {evex} vpminsq ymm17{k1}, ymm18, ymm31
evex_1670:
  {evex} vpminsq ymm17{k7}{z}, ymm18, ymm31
evex_1671:
  {evex} vpminsq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1672:
  {evex} vpminsq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1673:
  {evex} vpminsq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1674:
  {evex} vpminsq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1675:
  {evex} vpminsq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1676:
  {evex} vpminsq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1677:
  {evex} vpminsq zmm17, zmm18, zmm31
evex_1678:
  {evex} vpminsq zmm17{k1}, zmm18, zmm31
evex_1679:
  {evex} vpminsq zmm17{k7}{z}, zmm18, zmm31
evex_1680:
  {evex} vpminsq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1681:
  {evex} vpminsq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1682:
  {evex} vpminsq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1683:
  {evex} vpminsq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1684:
  {evex} vpminsq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1685:
  {evex} vpminsq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1686:
  {evex} vpminud xmm17, xmm18, xmm31
evex_1687:
  {evex} vpminud xmm17{k1}, xmm18, xmm31
evex_1688:
  {evex} vpminud xmm17{k7}{z}, xmm18, xmm31
evex_1689:
  {evex} vpminud xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1690:
  {evex} vpminud xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1691:
  {evex} vpminud xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1692:
  {evex} vpminud xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1693:
  {evex} vpminud xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1694:
  {evex} vpminud xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1695:
  {evex} vpminud ymm17, ymm18, ymm31
evex_1696:
  {evex} vpminud ymm17{k1}, ymm18, ymm31
evex_1697:
  {evex} vpminud ymm17{k7}{z}, ymm18, ymm31
evex_1698:
  {evex} vpminud ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1699:
  {evex} vpminud ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1700:
  {evex} vpminud ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1701:
  {evex} vpminud ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1702:
  {evex} vpminud ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1703:
  {evex} vpminud ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1704:
  {evex} vpminud zmm17, zmm18, zmm31
evex_1705:
  {evex} vpminud zmm17{k1}, zmm18, zmm31
evex_1706:
  {evex} vpminud zmm17{k7}{z}, zmm18, zmm31
evex_1707:
  {evex} vpminud zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1708:
  {evex} vpminud zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1709:
  {evex} vpminud zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1710:
  {evex} vpminud zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1711:
  {evex} vpminud zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1712:
  {evex} vpminud zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1713:
  {evex} vpminuq xmm17, xmm18, xmm31
evex_1714:
  {evex} vpminuq xmm17{k1}, xmm18, xmm31
evex_1715:
  {evex} vpminuq xmm17{k7}{z}, xmm18, xmm31
evex_1716:
  {evex} vpminuq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1717:
  {evex} vpminuq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1718:
  {evex} vpminuq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1719:
  {evex} vpminuq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1720:
  {evex} vpminuq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1721:
  {evex} vpminuq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1722:
  {evex} vpminuq ymm17, ymm18, ymm31
evex_1723:
  {evex} vpminuq ymm17{k1}, ymm18, ymm31
evex_1724:
  {evex} vpminuq ymm17{k7}{z}, ymm18, ymm31
evex_1725:
  {evex} vpminuq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1726:
  {evex} vpminuq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1727:
  {evex} vpminuq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1728:
  {evex} vpminuq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1729:
  {evex} vpminuq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1730:
  {evex} vpminuq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1731:
  {evex} vpminuq zmm17, zmm18, zmm31
evex_1732:
  {evex} vpminuq zmm17{k1}, zmm18, zmm31
evex_1733:
  {evex} vpminuq zmm17{k7}{z}, zmm18, zmm31
evex_1734:
  {evex} vpminuq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1735:
  {evex} vpminuq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1736:
  {evex} vpminuq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1737:
  {evex} vpminuq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1738:
  {evex} vpminuq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1739:
  {evex} vpminuq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1740:
  {evex} vpmaxsd xmm17, xmm18, xmm31
evex_1741:
  {evex} vpmaxsd xmm17{k1}, xmm18, xmm31
evex_1742:
  {evex} vpmaxsd xmm17{k7}{z}, xmm18, xmm31
evex_1743:
  {evex} vpmaxsd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1744:
  {evex} vpmaxsd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1745:
  {evex} vpmaxsd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1746:
  {evex} vpmaxsd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1747:
  {evex} vpmaxsd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1748:
  {evex} vpmaxsd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1749:
  {evex} vpmaxsd ymm17, ymm18, ymm31
evex_1750:
  {evex} vpmaxsd ymm17{k1}, ymm18, ymm31
evex_1751:
  {evex} vpmaxsd ymm17{k7}{z}, ymm18, ymm31
evex_1752:
  {evex} vpmaxsd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1753:
  {evex} vpmaxsd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1754:
  {evex} vpmaxsd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1755:
  {evex} vpmaxsd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1756:
  {evex} vpmaxsd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1757:
  {evex} vpmaxsd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1758:
  {evex} vpmaxsd zmm17, zmm18, zmm31
evex_1759:
  {evex} vpmaxsd zmm17{k1}, zmm18, zmm31
evex_1760:
  {evex} vpmaxsd zmm17{k7}{z}, zmm18, zmm31
evex_1761:
  {evex} vpmaxsd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1762:
  {evex} vpmaxsd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1763:
  {evex} vpmaxsd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1764:
  {evex} vpmaxsd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1765:
  {evex} vpmaxsd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1766:
  {evex} vpmaxsd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1767:
  {evex} vpmaxsq xmm17, xmm18, xmm31
evex_1768:
  {evex} vpmaxsq xmm17{k1}, xmm18, xmm31
evex_1769:
  {evex} vpmaxsq xmm17{k7}{z}, xmm18, xmm31
evex_1770:
  {evex} vpmaxsq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1771:
  {evex} vpmaxsq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1772:
  {evex} vpmaxsq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1773:
  {evex} vpmaxsq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1774:
  {evex} vpmaxsq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1775:
  {evex} vpmaxsq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1776:
  {evex} vpmaxsq ymm17, ymm18, ymm31
evex_1777:
  {evex} vpmaxsq ymm17{k1}, ymm18, ymm31
evex_1778:
  {evex} vpmaxsq ymm17{k7}{z}, ymm18, ymm31
evex_1779:
  {evex} vpmaxsq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1780:
  {evex} vpmaxsq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1781:
  {evex} vpmaxsq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1782:
  {evex} vpmaxsq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1783:
  {evex} vpmaxsq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1784:
  {evex} vpmaxsq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1785:
  {evex} vpmaxsq zmm17, zmm18, zmm31
evex_1786:
  {evex} vpmaxsq zmm17{k1}, zmm18, zmm31
evex_1787:
  {evex} vpmaxsq zmm17{k7}{z}, zmm18, zmm31
evex_1788:
  {evex} vpmaxsq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1789:
  {evex} vpmaxsq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1790:
  {evex} vpmaxsq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1791:
  {evex} vpmaxsq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1792:
  {evex} vpmaxsq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1793:
  {evex} vpmaxsq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1794:
  {evex} vpmaxud xmm17, xmm18, xmm31
evex_1795:
  {evex} vpmaxud xmm17{k1}, xmm18, xmm31
evex_1796:
  {evex} vpmaxud xmm17{k7}{z}, xmm18, xmm31
evex_1797:
  {evex} vpmaxud xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1798:
  {evex} vpmaxud xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1799:
  {evex} vpmaxud xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1800:
  {evex} vpmaxud xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1801:
  {evex} vpmaxud xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1802:
  {evex} vpmaxud xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1803:
  {evex} vpmaxud ymm17, ymm18, ymm31
evex_1804:
  {evex} vpmaxud ymm17{k1}, ymm18, ymm31
evex_1805:
  {evex} vpmaxud ymm17{k7}{z}, ymm18, ymm31
evex_1806:
  {evex} vpmaxud ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1807:
  {evex} vpmaxud ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1808:
  {evex} vpmaxud ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1809:
  {evex} vpmaxud ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1810:
  {evex} vpmaxud ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1811:
  {evex} vpmaxud ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1812:
  {evex} vpmaxud zmm17, zmm18, zmm31
evex_1813:
  {evex} vpmaxud zmm17{k1}, zmm18, zmm31
evex_1814:
  {evex} vpmaxud zmm17{k7}{z}, zmm18, zmm31
evex_1815:
  {evex} vpmaxud zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1816:
  {evex} vpmaxud zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1817:
  {evex} vpmaxud zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1818:
  {evex} vpmaxud zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1819:
  {evex} vpmaxud zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1820:
  {evex} vpmaxud zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1821:
  {evex} vpmaxuq xmm17, xmm18, xmm31
evex_1822:
  {evex} vpmaxuq xmm17{k1}, xmm18, xmm31
evex_1823:
  {evex} vpmaxuq xmm17{k7}{z}, xmm18, xmm31
evex_1824:
  {evex} vpmaxuq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1825:
  {evex} vpmaxuq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1826:
  {evex} vpmaxuq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1827:
  {evex} vpmaxuq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1828:
  {evex} vpmaxuq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1829:
  {evex} vpmaxuq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1830:
  {evex} vpmaxuq ymm17, ymm18, ymm31
evex_1831:
  {evex} vpmaxuq ymm17{k1}, ymm18, ymm31
evex_1832:
  {evex} vpmaxuq ymm17{k7}{z}, ymm18, ymm31
evex_1833:
  {evex} vpmaxuq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1834:
  {evex} vpmaxuq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1835:
  {evex} vpmaxuq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1836:
  {evex} vpmaxuq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1837:
  {evex} vpmaxuq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1838:
  {evex} vpmaxuq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1839:
  {evex} vpmaxuq zmm17, zmm18, zmm31
evex_1840:
  {evex} vpmaxuq zmm17{k1}, zmm18, zmm31
evex_1841:
  {evex} vpmaxuq zmm17{k7}{z}, zmm18, zmm31
evex_1842:
  {evex} vpmaxuq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1843:
  {evex} vpmaxuq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1844:
  {evex} vpmaxuq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1845:
  {evex} vpmaxuq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1846:
  {evex} vpmaxuq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1847:
  {evex} vpmaxuq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1848:
  {evex} vpsllvd xmm17, xmm18, xmm31
evex_1849:
  {evex} vpsllvd xmm17{k1}, xmm18, xmm31
evex_1850:
  {evex} vpsllvd xmm17{k7}{z}, xmm18, xmm31
evex_1851:
  {evex} vpsllvd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1852:
  {evex} vpsllvd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1853:
  {evex} vpsllvd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1854:
  {evex} vpsllvd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1855:
  {evex} vpsllvd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1856:
  {evex} vpsllvd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1857:
  {evex} vpsllvd ymm17, ymm18, ymm31
evex_1858:
  {evex} vpsllvd ymm17{k1}, ymm18, ymm31
evex_1859:
  {evex} vpsllvd ymm17{k7}{z}, ymm18, ymm31
evex_1860:
  {evex} vpsllvd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1861:
  {evex} vpsllvd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1862:
  {evex} vpsllvd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1863:
  {evex} vpsllvd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1864:
  {evex} vpsllvd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1865:
  {evex} vpsllvd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1866:
  {evex} vpsllvd zmm17, zmm18, zmm31
evex_1867:
  {evex} vpsllvd zmm17{k1}, zmm18, zmm31
evex_1868:
  {evex} vpsllvd zmm17{k7}{z}, zmm18, zmm31
evex_1869:
  {evex} vpsllvd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1870:
  {evex} vpsllvd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1871:
  {evex} vpsllvd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1872:
  {evex} vpsllvd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1873:
  {evex} vpsllvd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1874:
  {evex} vpsllvd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1875:
  {evex} vpsllvq xmm17, xmm18, xmm31
evex_1876:
  {evex} vpsllvq xmm17{k1}, xmm18, xmm31
evex_1877:
  {evex} vpsllvq xmm17{k7}{z}, xmm18, xmm31
evex_1878:
  {evex} vpsllvq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1879:
  {evex} vpsllvq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1880:
  {evex} vpsllvq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1881:
  {evex} vpsllvq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1882:
  {evex} vpsllvq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1883:
  {evex} vpsllvq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1884:
  {evex} vpsllvq ymm17, ymm18, ymm31
evex_1885:
  {evex} vpsllvq ymm17{k1}, ymm18, ymm31
evex_1886:
  {evex} vpsllvq ymm17{k7}{z}, ymm18, ymm31
evex_1887:
  {evex} vpsllvq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1888:
  {evex} vpsllvq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1889:
  {evex} vpsllvq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1890:
  {evex} vpsllvq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1891:
  {evex} vpsllvq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1892:
  {evex} vpsllvq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1893:
  {evex} vpsllvq zmm17, zmm18, zmm31
evex_1894:
  {evex} vpsllvq zmm17{k1}, zmm18, zmm31
evex_1895:
  {evex} vpsllvq zmm17{k7}{z}, zmm18, zmm31
evex_1896:
  {evex} vpsllvq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1897:
  {evex} vpsllvq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1898:
  {evex} vpsllvq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1899:
  {evex} vpsllvq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1900:
  {evex} vpsllvq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1901:
  {evex} vpsllvq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1902:
  {evex} vpsrlvd xmm17, xmm18, xmm31
evex_1903:
  {evex} vpsrlvd xmm17{k1}, xmm18, xmm31
evex_1904:
  {evex} vpsrlvd xmm17{k7}{z}, xmm18, xmm31
evex_1905:
  {evex} vpsrlvd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1906:
  {evex} vpsrlvd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1907:
  {evex} vpsrlvd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1908:
  {evex} vpsrlvd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1909:
  {evex} vpsrlvd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1910:
  {evex} vpsrlvd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1911:
  {evex} vpsrlvd ymm17, ymm18, ymm31
evex_1912:
  {evex} vpsrlvd ymm17{k1}, ymm18, ymm31
evex_1913:
  {evex} vpsrlvd ymm17{k7}{z}, ymm18, ymm31
evex_1914:
  {evex} vpsrlvd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1915:
  {evex} vpsrlvd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1916:
  {evex} vpsrlvd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1917:
  {evex} vpsrlvd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1918:
  {evex} vpsrlvd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1919:
  {evex} vpsrlvd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1920:
  {evex} vpsrlvd zmm17, zmm18, zmm31
evex_1921:
  {evex} vpsrlvd zmm17{k1}, zmm18, zmm31
evex_1922:
  {evex} vpsrlvd zmm17{k7}{z}, zmm18, zmm31
evex_1923:
  {evex} vpsrlvd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1924:
  {evex} vpsrlvd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1925:
  {evex} vpsrlvd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1926:
  {evex} vpsrlvd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1927:
  {evex} vpsrlvd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1928:
  {evex} vpsrlvd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1929:
  {evex} vpsrlvq xmm17, xmm18, xmm31
evex_1930:
  {evex} vpsrlvq xmm17{k1}, xmm18, xmm31
evex_1931:
  {evex} vpsrlvq xmm17{k7}{z}, xmm18, xmm31
evex_1932:
  {evex} vpsrlvq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1933:
  {evex} vpsrlvq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1934:
  {evex} vpsrlvq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1935:
  {evex} vpsrlvq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1936:
  {evex} vpsrlvq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1937:
  {evex} vpsrlvq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1938:
  {evex} vpsrlvq ymm17, ymm18, ymm31
evex_1939:
  {evex} vpsrlvq ymm17{k1}, ymm18, ymm31
evex_1940:
  {evex} vpsrlvq ymm17{k7}{z}, ymm18, ymm31
evex_1941:
  {evex} vpsrlvq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1942:
  {evex} vpsrlvq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1943:
  {evex} vpsrlvq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1944:
  {evex} vpsrlvq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1945:
  {evex} vpsrlvq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1946:
  {evex} vpsrlvq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1947:
  {evex} vpsrlvq zmm17, zmm18, zmm31
evex_1948:
  {evex} vpsrlvq zmm17{k1}, zmm18, zmm31
evex_1949:
  {evex} vpsrlvq zmm17{k7}{z}, zmm18, zmm31
evex_1950:
  {evex} vpsrlvq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1951:
  {evex} vpsrlvq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1952:
  {evex} vpsrlvq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1953:
  {evex} vpsrlvq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1954:
  {evex} vpsrlvq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1955:
  {evex} vpsrlvq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_1956:
  {evex} vpsravd xmm17, xmm18, xmm31
evex_1957:
  {evex} vpsravd xmm17{k1}, xmm18, xmm31
evex_1958:
  {evex} vpsravd xmm17{k7}{z}, xmm18, xmm31
evex_1959:
  {evex} vpsravd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1960:
  {evex} vpsravd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1961:
  {evex} vpsravd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1962:
  {evex} vpsravd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1963:
  {evex} vpsravd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1964:
  {evex} vpsravd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_1965:
  {evex} vpsravd ymm17, ymm18, ymm31
evex_1966:
  {evex} vpsravd ymm17{k1}, ymm18, ymm31
evex_1967:
  {evex} vpsravd ymm17{k7}{z}, ymm18, ymm31
evex_1968:
  {evex} vpsravd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1969:
  {evex} vpsravd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1970:
  {evex} vpsravd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1971:
  {evex} vpsravd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1972:
  {evex} vpsravd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1973:
  {evex} vpsravd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_1974:
  {evex} vpsravd zmm17, zmm18, zmm31
evex_1975:
  {evex} vpsravd zmm17{k1}, zmm18, zmm31
evex_1976:
  {evex} vpsravd zmm17{k7}{z}, zmm18, zmm31
evex_1977:
  {evex} vpsravd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_1978:
  {evex} vpsravd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1979:
  {evex} vpsravd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_1980:
  {evex} vpsravd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1981:
  {evex} vpsravd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1982:
  {evex} vpsravd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_1983:
  {evex} vpsravq xmm17, xmm18, xmm31
evex_1984:
  {evex} vpsravq xmm17{k1}, xmm18, xmm31
evex_1985:
  {evex} vpsravq xmm17{k7}{z}, xmm18, xmm31
evex_1986:
  {evex} vpsravq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_1987:
  {evex} vpsravq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1988:
  {evex} vpsravq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_1989:
  {evex} vpsravq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1990:
  {evex} vpsravq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1991:
  {evex} vpsravq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_1992:
  {evex} vpsravq ymm17, ymm18, ymm31
evex_1993:
  {evex} vpsravq ymm17{k1}, ymm18, ymm31
evex_1994:
  {evex} vpsravq ymm17{k7}{z}, ymm18, ymm31
evex_1995:
  {evex} vpsravq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_1996:
  {evex} vpsravq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1997:
  {evex} vpsravq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_1998:
  {evex} vpsravq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_1999:
  {evex} vpsravq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2000:
  {evex} vpsravq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2001:
  {evex} vpsravq zmm17, zmm18, zmm31
evex_2002:
  {evex} vpsravq zmm17{k1}, zmm18, zmm31
evex_2003:
  {evex} vpsravq zmm17{k7}{z}, zmm18, zmm31
evex_2004:
  {evex} vpsravq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_2005:
  {evex} vpsravq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2006:
  {evex} vpsravq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2007:
  {evex} vpsravq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2008:
  {evex} vpsravq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2009:
  {evex} vpsravq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2010:
  {evex} vprolvd xmm17, xmm18, xmm31
evex_2011:
  {evex} vprolvd xmm17{k1}, xmm18, xmm31
evex_2012:
  {evex} vprolvd xmm17{k7}{z}, xmm18, xmm31
evex_2013:
  {evex} vprolvd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_2014:
  {evex} vprolvd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2015:
  {evex} vprolvd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2016:
  {evex} vprolvd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_2017:
  {evex} vprolvd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_2018:
  {evex} vprolvd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_2019:
  {evex} vprolvd ymm17, ymm18, ymm31
evex_2020:
  {evex} vprolvd ymm17{k1}, ymm18, ymm31
evex_2021:
  {evex} vprolvd ymm17{k7}{z}, ymm18, ymm31
evex_2022:
  {evex} vprolvd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_2023:
  {evex} vprolvd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2024:
  {evex} vprolvd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2025:
  {evex} vprolvd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_2026:
  {evex} vprolvd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_2027:
  {evex} vprolvd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_2028:
  {evex} vprolvd zmm17, zmm18, zmm31
evex_2029:
  {evex} vprolvd zmm17{k1}, zmm18, zmm31
evex_2030:
  {evex} vprolvd zmm17{k7}{z}, zmm18, zmm31
evex_2031:
  {evex} vprolvd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_2032:
  {evex} vprolvd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2033:
  {evex} vprolvd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2034:
  {evex} vprolvd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_2035:
  {evex} vprolvd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_2036:
  {evex} vprolvd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_2037:
  {evex} vprolvq xmm17, xmm18, xmm31
evex_2038:
  {evex} vprolvq xmm17{k1}, xmm18, xmm31
evex_2039:
  {evex} vprolvq xmm17{k7}{z}, xmm18, xmm31
evex_2040:
  {evex} vprolvq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_2041:
  {evex} vprolvq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2042:
  {evex} vprolvq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2043:
  {evex} vprolvq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2044:
  {evex} vprolvq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2045:
  {evex} vprolvq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2046:
  {evex} vprolvq ymm17, ymm18, ymm31
evex_2047:
  {evex} vprolvq ymm17{k1}, ymm18, ymm31
evex_2048:
  {evex} vprolvq ymm17{k7}{z}, ymm18, ymm31
evex_2049:
  {evex} vprolvq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_2050:
  {evex} vprolvq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2051:
  {evex} vprolvq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2052:
  {evex} vprolvq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2053:
  {evex} vprolvq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2054:
  {evex} vprolvq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2055:
  {evex} vprolvq zmm17, zmm18, zmm31
evex_2056:
  {evex} vprolvq zmm17{k1}, zmm18, zmm31
evex_2057:
  {evex} vprolvq zmm17{k7}{z}, zmm18, zmm31
evex_2058:
  {evex} vprolvq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_2059:
  {evex} vprolvq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2060:
  {evex} vprolvq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2061:
  {evex} vprolvq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2062:
  {evex} vprolvq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2063:
  {evex} vprolvq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2064:
  {evex} vprorvd xmm17, xmm18, xmm31
evex_2065:
  {evex} vprorvd xmm17{k1}, xmm18, xmm31
evex_2066:
  {evex} vprorvd xmm17{k7}{z}, xmm18, xmm31
evex_2067:
  {evex} vprorvd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_2068:
  {evex} vprorvd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2069:
  {evex} vprorvd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2070:
  {evex} vprorvd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_2071:
  {evex} vprorvd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_2072:
  {evex} vprorvd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_2073:
  {evex} vprorvd ymm17, ymm18, ymm31
evex_2074:
  {evex} vprorvd ymm17{k1}, ymm18, ymm31
evex_2075:
  {evex} vprorvd ymm17{k7}{z}, ymm18, ymm31
evex_2076:
  {evex} vprorvd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_2077:
  {evex} vprorvd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2078:
  {evex} vprorvd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2079:
  {evex} vprorvd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_2080:
  {evex} vprorvd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_2081:
  {evex} vprorvd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_2082:
  {evex} vprorvd zmm17, zmm18, zmm31
evex_2083:
  {evex} vprorvd zmm17{k1}, zmm18, zmm31
evex_2084:
  {evex} vprorvd zmm17{k7}{z}, zmm18, zmm31
evex_2085:
  {evex} vprorvd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_2086:
  {evex} vprorvd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2087:
  {evex} vprorvd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2088:
  {evex} vprorvd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_2089:
  {evex} vprorvd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_2090:
  {evex} vprorvd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_2091:
  {evex} vprorvq xmm17, xmm18, xmm31
evex_2092:
  {evex} vprorvq xmm17{k1}, xmm18, xmm31
evex_2093:
  {evex} vprorvq xmm17{k7}{z}, xmm18, xmm31
evex_2094:
  {evex} vprorvq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_2095:
  {evex} vprorvq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2096:
  {evex} vprorvq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2097:
  {evex} vprorvq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2098:
  {evex} vprorvq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2099:
  {evex} vprorvq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2100:
  {evex} vprorvq ymm17, ymm18, ymm31
evex_2101:
  {evex} vprorvq ymm17{k1}, ymm18, ymm31
evex_2102:
  {evex} vprorvq ymm17{k7}{z}, ymm18, ymm31
evex_2103:
  {evex} vprorvq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_2104:
  {evex} vprorvq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2105:
  {evex} vprorvq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2106:
  {evex} vprorvq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2107:
  {evex} vprorvq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2108:
  {evex} vprorvq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2109:
  {evex} vprorvq zmm17, zmm18, zmm31
evex_2110:
  {evex} vprorvq zmm17{k1}, zmm18, zmm31
evex_2111:
  {evex} vprorvq zmm17{k7}{z}, zmm18, zmm31
evex_2112:
  {evex} vprorvq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_2113:
  {evex} vprorvq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2114:
  {evex} vprorvq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2115:
  {evex} vprorvq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2116:
  {evex} vprorvq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2117:
  {evex} vprorvq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2118:
  {evex} vpmulld xmm17, xmm18, xmm31
evex_2119:
  {evex} vpmulld xmm17{k1}, xmm18, xmm31
evex_2120:
  {evex} vpmulld xmm17{k7}{z}, xmm18, xmm31
evex_2121:
  {evex} vpmulld xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_2122:
  {evex} vpmulld xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2123:
  {evex} vpmulld xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2124:
  {evex} vpmulld xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_2125:
  {evex} vpmulld xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_2126:
  {evex} vpmulld xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_2127:
  {evex} vpmulld ymm17, ymm18, ymm31
evex_2128:
  {evex} vpmulld ymm17{k1}, ymm18, ymm31
evex_2129:
  {evex} vpmulld ymm17{k7}{z}, ymm18, ymm31
evex_2130:
  {evex} vpmulld ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_2131:
  {evex} vpmulld ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2132:
  {evex} vpmulld ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2133:
  {evex} vpmulld ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_2134:
  {evex} vpmulld ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_2135:
  {evex} vpmulld ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_2136:
  {evex} vpmulld zmm17, zmm18, zmm31
evex_2137:
  {evex} vpmulld zmm17{k1}, zmm18, zmm31
evex_2138:
  {evex} vpmulld zmm17{k7}{z}, zmm18, zmm31
evex_2139:
  {evex} vpmulld zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_2140:
  {evex} vpmulld zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2141:
  {evex} vpmulld zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2142:
  {evex} vpmulld zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_2143:
  {evex} vpmulld zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_2144:
  {evex} vpmulld zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_2145:
  {evex} vpmuldq xmm17, xmm18, xmm31
evex_2146:
  {evex} vpmuldq xmm17{k1}, xmm18, xmm31
evex_2147:
  {evex} vpmuldq xmm17{k7}{z}, xmm18, xmm31
evex_2148:
  {evex} vpmuldq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_2149:
  {evex} vpmuldq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2150:
  {evex} vpmuldq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2151:
  {evex} vpmuldq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2152:
  {evex} vpmuldq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2153:
  {evex} vpmuldq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2154:
  {evex} vpmuldq ymm17, ymm18, ymm31
evex_2155:
  {evex} vpmuldq ymm17{k1}, ymm18, ymm31
evex_2156:
  {evex} vpmuldq ymm17{k7}{z}, ymm18, ymm31
evex_2157:
  {evex} vpmuldq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_2158:
  {evex} vpmuldq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2159:
  {evex} vpmuldq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2160:
  {evex} vpmuldq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2161:
  {evex} vpmuldq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2162:
  {evex} vpmuldq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2163:
  {evex} vpmuldq zmm17, zmm18, zmm31
evex_2164:
  {evex} vpmuldq zmm17{k1}, zmm18, zmm31
evex_2165:
  {evex} vpmuldq zmm17{k7}{z}, zmm18, zmm31
evex_2166:
  {evex} vpmuldq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_2167:
  {evex} vpmuldq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2168:
  {evex} vpmuldq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2169:
  {evex} vpmuldq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2170:
  {evex} vpmuldq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2171:
  {evex} vpmuldq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2172:
  {evex} vpmuludq xmm17, xmm18, xmm31
evex_2173:
  {evex} vpmuludq xmm17{k1}, xmm18, xmm31
evex_2174:
  {evex} vpmuludq xmm17{k7}{z}, xmm18, xmm31
evex_2175:
  {evex} vpmuludq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_2176:
  {evex} vpmuludq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2177:
  {evex} vpmuludq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_2178:
  {evex} vpmuludq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2179:
  {evex} vpmuludq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2180:
  {evex} vpmuludq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_2181:
  {evex} vpmuludq ymm17, ymm18, ymm31
evex_2182:
  {evex} vpmuludq ymm17{k1}, ymm18, ymm31
evex_2183:
  {evex} vpmuludq ymm17{k7}{z}, ymm18, ymm31
evex_2184:
  {evex} vpmuludq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_2185:
  {evex} vpmuludq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2186:
  {evex} vpmuludq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_2187:
  {evex} vpmuludq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2188:
  {evex} vpmuludq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2189:
  {evex} vpmuludq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_2190:
  {evex} vpmuludq zmm17, zmm18, zmm31
evex_2191:
  {evex} vpmuludq zmm17{k1}, zmm18, zmm31
evex_2192:
  {evex} vpmuludq zmm17{k7}{z}, zmm18, zmm31
evex_2193:
  {evex} vpmuludq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_2194:
  {evex} vpmuludq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2195:
  {evex} vpmuludq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_2196:
  {evex} vpmuludq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2197:
  {evex} vpmuludq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2198:
  {evex} vpmuludq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_2199:
  {evex} vpandd xmm0{k1}, xmm11, xmm3
evex_2200:
  {evex} vpandd xmm7{k1}, xmm18, xmm20
evex_2201:
  {evex} vpandd xmm8{k1}, xmm19, xmm27
evex_2202:
  {evex} vpandd xmm15{k1}, xmm26, xmm12
evex_2203:
  {evex} vpandd xmm16{k1}, xmm27, xmm19
evex_2204:
  {evex} vpandd xmm23{k1}, xmm2, xmm4
evex_2205:
  {evex} vpandd xmm24{k1}, xmm3, xmm11
evex_2206:
  {evex} vpandd xmm31{k1}, xmm10, xmm28
evex_2207:
  {evex} vpandd ymm0{k1}, ymm11, ymm3
evex_2208:
  {evex} vpandd ymm7{k1}, ymm18, ymm20
evex_2209:
  {evex} vpandd ymm8{k1}, ymm19, ymm27
evex_2210:
  {evex} vpandd ymm15{k1}, ymm26, ymm12
evex_2211:
  {evex} vpandd ymm16{k1}, ymm27, ymm19
evex_2212:
  {evex} vpandd ymm23{k1}, ymm2, ymm4
evex_2213:
  {evex} vpandd ymm24{k1}, ymm3, ymm11
evex_2214:
  {evex} vpandd ymm31{k1}, ymm10, ymm28
evex_2215:
  {evex} vpandd zmm0{k1}, zmm11, zmm3
evex_2216:
  {evex} vpandd zmm1{k1}, zmm12, zmm10
evex_2217:
  {evex} vpandd zmm2{k1}, zmm13, zmm17
evex_2218:
  {evex} vpandd zmm3{k1}, zmm14, zmm24
evex_2219:
  {evex} vpandd zmm4{k1}, zmm15, zmm31
evex_2220:
  {evex} vpandd zmm5{k1}, zmm16, zmm6
evex_2221:
  {evex} vpandd zmm6{k1}, zmm17, zmm13
evex_2222:
  {evex} vpandd zmm7{k1}, zmm18, zmm20
evex_2223:
  {evex} vpandd zmm8{k1}, zmm19, zmm27
evex_2224:
  {evex} vpandd zmm9{k1}, zmm20, zmm2
evex_2225:
  {evex} vpandd zmm10{k1}, zmm21, zmm9
evex_2226:
  {evex} vpandd zmm11{k1}, zmm22, zmm16
evex_2227:
  {evex} vpandd zmm12{k1}, zmm23, zmm23
evex_2228:
  {evex} vpandd zmm13{k1}, zmm24, zmm30
evex_2229:
  {evex} vpandd zmm14{k1}, zmm25, zmm5
evex_2230:
  {evex} vpandd zmm15{k1}, zmm26, zmm12
evex_2231:
  {evex} vpandd zmm16{k1}, zmm27, zmm19
evex_2232:
  {evex} vpandd zmm17{k1}, zmm28, zmm26
evex_2233:
  {evex} vpandd zmm18{k1}, zmm29, zmm1
evex_2234:
  {evex} vpandd zmm19{k1}, zmm30, zmm8
evex_2235:
  {evex} vpandd zmm20{k1}, zmm31, zmm15
evex_2236:
  {evex} vpandd zmm21{k1}, zmm0, zmm22
evex_2237:
  {evex} vpandd zmm22{k1}, zmm1, zmm29
evex_2238:
  {evex} vpandd zmm23{k1}, zmm2, zmm4
evex_2239:
  {evex} vpandd zmm24{k1}, zmm3, zmm11
evex_2240:
  {evex} vpandd zmm25{k1}, zmm4, zmm18
evex_2241:
  {evex} vpandd zmm26{k1}, zmm5, zmm25
evex_2242:
  {evex} vpandd zmm27{k1}, zmm6, zmm0
evex_2243:
  {evex} vpandd zmm28{k1}, zmm7, zmm7
evex_2244:
  {evex} vpandd zmm29{k1}, zmm8, zmm14
evex_2245:
  {evex} vpandd zmm30{k1}, zmm9, zmm21
evex_2246:
  {evex} vpandd zmm31{k1}, zmm10, zmm28
evex_2247:
  {evex} vpandq xmm0{k1}, xmm11, xmm3
evex_2248:
  {evex} vpandq xmm7{k1}, xmm18, xmm20
evex_2249:
  {evex} vpandq xmm8{k1}, xmm19, xmm27
evex_2250:
  {evex} vpandq xmm15{k1}, xmm26, xmm12
evex_2251:
  {evex} vpandq xmm16{k1}, xmm27, xmm19
evex_2252:
  {evex} vpandq xmm23{k1}, xmm2, xmm4
evex_2253:
  {evex} vpandq xmm24{k1}, xmm3, xmm11
evex_2254:
  {evex} vpandq xmm31{k1}, xmm10, xmm28
evex_2255:
  {evex} vpandq ymm0{k1}, ymm11, ymm3
evex_2256:
  {evex} vpandq ymm7{k1}, ymm18, ymm20
evex_2257:
  {evex} vpandq ymm8{k1}, ymm19, ymm27
evex_2258:
  {evex} vpandq ymm15{k1}, ymm26, ymm12
evex_2259:
  {evex} vpandq ymm16{k1}, ymm27, ymm19
evex_2260:
  {evex} vpandq ymm23{k1}, ymm2, ymm4
evex_2261:
  {evex} vpandq ymm24{k1}, ymm3, ymm11
evex_2262:
  {evex} vpandq ymm31{k1}, ymm10, ymm28
evex_2263:
  {evex} vpandq zmm0{k1}, zmm11, zmm3
evex_2264:
  {evex} vpandq zmm1{k1}, zmm12, zmm10
evex_2265:
  {evex} vpandq zmm2{k1}, zmm13, zmm17
evex_2266:
  {evex} vpandq zmm3{k1}, zmm14, zmm24
evex_2267:
  {evex} vpandq zmm4{k1}, zmm15, zmm31
evex_2268:
  {evex} vpandq zmm5{k1}, zmm16, zmm6
evex_2269:
  {evex} vpandq zmm6{k1}, zmm17, zmm13
evex_2270:
  {evex} vpandq zmm7{k1}, zmm18, zmm20
evex_2271:
  {evex} vpandq zmm8{k1}, zmm19, zmm27
evex_2272:
  {evex} vpandq zmm9{k1}, zmm20, zmm2
evex_2273:
  {evex} vpandq zmm10{k1}, zmm21, zmm9
evex_2274:
  {evex} vpandq zmm11{k1}, zmm22, zmm16
evex_2275:
  {evex} vpandq zmm12{k1}, zmm23, zmm23
evex_2276:
  {evex} vpandq zmm13{k1}, zmm24, zmm30
evex_2277:
  {evex} vpandq zmm14{k1}, zmm25, zmm5
evex_2278:
  {evex} vpandq zmm15{k1}, zmm26, zmm12
evex_2279:
  {evex} vpandq zmm16{k1}, zmm27, zmm19
evex_2280:
  {evex} vpandq zmm17{k1}, zmm28, zmm26
evex_2281:
  {evex} vpandq zmm18{k1}, zmm29, zmm1
evex_2282:
  {evex} vpandq zmm19{k1}, zmm30, zmm8
evex_2283:
  {evex} vpandq zmm20{k1}, zmm31, zmm15
evex_2284:
  {evex} vpandq zmm21{k1}, zmm0, zmm22
evex_2285:
  {evex} vpandq zmm22{k1}, zmm1, zmm29
evex_2286:
  {evex} vpandq zmm23{k1}, zmm2, zmm4
evex_2287:
  {evex} vpandq zmm24{k1}, zmm3, zmm11
evex_2288:
  {evex} vpandq zmm25{k1}, zmm4, zmm18
evex_2289:
  {evex} vpandq zmm26{k1}, zmm5, zmm25
evex_2290:
  {evex} vpandq zmm27{k1}, zmm6, zmm0
evex_2291:
  {evex} vpandq zmm28{k1}, zmm7, zmm7
evex_2292:
  {evex} vpandq zmm29{k1}, zmm8, zmm14
evex_2293:
  {evex} vpandq zmm30{k1}, zmm9, zmm21
evex_2294:
  {evex} vpandq zmm31{k1}, zmm10, zmm28
evex_2295:
  {evex} vpandnd xmm0{k1}, xmm11, xmm3
evex_2296:
  {evex} vpandnd xmm7{k1}, xmm18, xmm20
evex_2297:
  {evex} vpandnd xmm8{k1}, xmm19, xmm27
evex_2298:
  {evex} vpandnd xmm15{k1}, xmm26, xmm12
evex_2299:
  {evex} vpandnd xmm16{k1}, xmm27, xmm19
evex_2300:
  {evex} vpandnd xmm23{k1}, xmm2, xmm4
evex_2301:
  {evex} vpandnd xmm24{k1}, xmm3, xmm11
evex_2302:
  {evex} vpandnd xmm31{k1}, xmm10, xmm28
evex_2303:
  {evex} vpandnd ymm0{k1}, ymm11, ymm3
evex_2304:
  {evex} vpandnd ymm7{k1}, ymm18, ymm20
evex_2305:
  {evex} vpandnd ymm8{k1}, ymm19, ymm27
evex_2306:
  {evex} vpandnd ymm15{k1}, ymm26, ymm12
evex_2307:
  {evex} vpandnd ymm16{k1}, ymm27, ymm19
evex_2308:
  {evex} vpandnd ymm23{k1}, ymm2, ymm4
evex_2309:
  {evex} vpandnd ymm24{k1}, ymm3, ymm11
evex_2310:
  {evex} vpandnd ymm31{k1}, ymm10, ymm28
evex_2311:
  {evex} vpandnd zmm0{k1}, zmm11, zmm3
evex_2312:
  {evex} vpandnd zmm1{k1}, zmm12, zmm10
evex_2313:
  {evex} vpandnd zmm2{k1}, zmm13, zmm17
evex_2314:
  {evex} vpandnd zmm3{k1}, zmm14, zmm24
evex_2315:
  {evex} vpandnd zmm4{k1}, zmm15, zmm31
evex_2316:
  {evex} vpandnd zmm5{k1}, zmm16, zmm6
evex_2317:
  {evex} vpandnd zmm6{k1}, zmm17, zmm13
evex_2318:
  {evex} vpandnd zmm7{k1}, zmm18, zmm20
evex_2319:
  {evex} vpandnd zmm8{k1}, zmm19, zmm27
evex_2320:
  {evex} vpandnd zmm9{k1}, zmm20, zmm2
evex_2321:
  {evex} vpandnd zmm10{k1}, zmm21, zmm9
evex_2322:
  {evex} vpandnd zmm11{k1}, zmm22, zmm16
evex_2323:
  {evex} vpandnd zmm12{k1}, zmm23, zmm23
evex_2324:
  {evex} vpandnd zmm13{k1}, zmm24, zmm30
evex_2325:
  {evex} vpandnd zmm14{k1}, zmm25, zmm5
evex_2326:
  {evex} vpandnd zmm15{k1}, zmm26, zmm12
evex_2327:
  {evex} vpandnd zmm16{k1}, zmm27, zmm19
evex_2328:
  {evex} vpandnd zmm17{k1}, zmm28, zmm26
evex_2329:
  {evex} vpandnd zmm18{k1}, zmm29, zmm1
evex_2330:
  {evex} vpandnd zmm19{k1}, zmm30, zmm8
evex_2331:
  {evex} vpandnd zmm20{k1}, zmm31, zmm15
evex_2332:
  {evex} vpandnd zmm21{k1}, zmm0, zmm22
evex_2333:
  {evex} vpandnd zmm22{k1}, zmm1, zmm29
evex_2334:
  {evex} vpandnd zmm23{k1}, zmm2, zmm4
evex_2335:
  {evex} vpandnd zmm24{k1}, zmm3, zmm11
evex_2336:
  {evex} vpandnd zmm25{k1}, zmm4, zmm18
evex_2337:
  {evex} vpandnd zmm26{k1}, zmm5, zmm25
evex_2338:
  {evex} vpandnd zmm27{k1}, zmm6, zmm0
evex_2339:
  {evex} vpandnd zmm28{k1}, zmm7, zmm7
evex_2340:
  {evex} vpandnd zmm29{k1}, zmm8, zmm14
evex_2341:
  {evex} vpandnd zmm30{k1}, zmm9, zmm21
evex_2342:
  {evex} vpandnd zmm31{k1}, zmm10, zmm28
evex_2343:
  {evex} vpandnq xmm0{k1}, xmm11, xmm3
evex_2344:
  {evex} vpandnq xmm7{k1}, xmm18, xmm20
evex_2345:
  {evex} vpandnq xmm8{k1}, xmm19, xmm27
evex_2346:
  {evex} vpandnq xmm15{k1}, xmm26, xmm12
evex_2347:
  {evex} vpandnq xmm16{k1}, xmm27, xmm19
evex_2348:
  {evex} vpandnq xmm23{k1}, xmm2, xmm4
evex_2349:
  {evex} vpandnq xmm24{k1}, xmm3, xmm11
evex_2350:
  {evex} vpandnq xmm31{k1}, xmm10, xmm28
evex_2351:
  {evex} vpandnq ymm0{k1}, ymm11, ymm3
evex_2352:
  {evex} vpandnq ymm7{k1}, ymm18, ymm20
evex_2353:
  {evex} vpandnq ymm8{k1}, ymm19, ymm27
evex_2354:
  {evex} vpandnq ymm15{k1}, ymm26, ymm12
evex_2355:
  {evex} vpandnq ymm16{k1}, ymm27, ymm19
evex_2356:
  {evex} vpandnq ymm23{k1}, ymm2, ymm4
evex_2357:
  {evex} vpandnq ymm24{k1}, ymm3, ymm11
evex_2358:
  {evex} vpandnq ymm31{k1}, ymm10, ymm28
evex_2359:
  {evex} vpandnq zmm0{k1}, zmm11, zmm3
evex_2360:
  {evex} vpandnq zmm1{k1}, zmm12, zmm10
evex_2361:
  {evex} vpandnq zmm2{k1}, zmm13, zmm17
evex_2362:
  {evex} vpandnq zmm3{k1}, zmm14, zmm24
evex_2363:
  {evex} vpandnq zmm4{k1}, zmm15, zmm31
evex_2364:
  {evex} vpandnq zmm5{k1}, zmm16, zmm6
evex_2365:
  {evex} vpandnq zmm6{k1}, zmm17, zmm13
evex_2366:
  {evex} vpandnq zmm7{k1}, zmm18, zmm20
evex_2367:
  {evex} vpandnq zmm8{k1}, zmm19, zmm27
evex_2368:
  {evex} vpandnq zmm9{k1}, zmm20, zmm2
evex_2369:
  {evex} vpandnq zmm10{k1}, zmm21, zmm9
evex_2370:
  {evex} vpandnq zmm11{k1}, zmm22, zmm16
evex_2371:
  {evex} vpandnq zmm12{k1}, zmm23, zmm23
evex_2372:
  {evex} vpandnq zmm13{k1}, zmm24, zmm30
evex_2373:
  {evex} vpandnq zmm14{k1}, zmm25, zmm5
evex_2374:
  {evex} vpandnq zmm15{k1}, zmm26, zmm12
evex_2375:
  {evex} vpandnq zmm16{k1}, zmm27, zmm19
evex_2376:
  {evex} vpandnq zmm17{k1}, zmm28, zmm26
evex_2377:
  {evex} vpandnq zmm18{k1}, zmm29, zmm1
evex_2378:
  {evex} vpandnq zmm19{k1}, zmm30, zmm8
evex_2379:
  {evex} vpandnq zmm20{k1}, zmm31, zmm15
evex_2380:
  {evex} vpandnq zmm21{k1}, zmm0, zmm22
evex_2381:
  {evex} vpandnq zmm22{k1}, zmm1, zmm29
evex_2382:
  {evex} vpandnq zmm23{k1}, zmm2, zmm4
evex_2383:
  {evex} vpandnq zmm24{k1}, zmm3, zmm11
evex_2384:
  {evex} vpandnq zmm25{k1}, zmm4, zmm18
evex_2385:
  {evex} vpandnq zmm26{k1}, zmm5, zmm25
evex_2386:
  {evex} vpandnq zmm27{k1}, zmm6, zmm0
evex_2387:
  {evex} vpandnq zmm28{k1}, zmm7, zmm7
evex_2388:
  {evex} vpandnq zmm29{k1}, zmm8, zmm14
evex_2389:
  {evex} vpandnq zmm30{k1}, zmm9, zmm21
evex_2390:
  {evex} vpandnq zmm31{k1}, zmm10, zmm28
evex_2391:
  {evex} vpord xmm0{k1}, xmm11, xmm3
evex_2392:
  {evex} vpord xmm7{k1}, xmm18, xmm20
evex_2393:
  {evex} vpord xmm8{k1}, xmm19, xmm27
evex_2394:
  {evex} vpord xmm15{k1}, xmm26, xmm12
evex_2395:
  {evex} vpord xmm16{k1}, xmm27, xmm19
evex_2396:
  {evex} vpord xmm23{k1}, xmm2, xmm4
evex_2397:
  {evex} vpord xmm24{k1}, xmm3, xmm11
evex_2398:
  {evex} vpord xmm31{k1}, xmm10, xmm28
evex_2399:
  {evex} vpord ymm0{k1}, ymm11, ymm3
evex_2400:
  {evex} vpord ymm7{k1}, ymm18, ymm20
evex_2401:
  {evex} vpord ymm8{k1}, ymm19, ymm27
evex_2402:
  {evex} vpord ymm15{k1}, ymm26, ymm12
evex_2403:
  {evex} vpord ymm16{k1}, ymm27, ymm19
evex_2404:
  {evex} vpord ymm23{k1}, ymm2, ymm4
evex_2405:
  {evex} vpord ymm24{k1}, ymm3, ymm11
evex_2406:
  {evex} vpord ymm31{k1}, ymm10, ymm28
evex_2407:
  {evex} vpord zmm0{k1}, zmm11, zmm3
evex_2408:
  {evex} vpord zmm1{k1}, zmm12, zmm10
evex_2409:
  {evex} vpord zmm2{k1}, zmm13, zmm17
evex_2410:
  {evex} vpord zmm3{k1}, zmm14, zmm24
evex_2411:
  {evex} vpord zmm4{k1}, zmm15, zmm31
evex_2412:
  {evex} vpord zmm5{k1}, zmm16, zmm6
evex_2413:
  {evex} vpord zmm6{k1}, zmm17, zmm13
evex_2414:
  {evex} vpord zmm7{k1}, zmm18, zmm20
evex_2415:
  {evex} vpord zmm8{k1}, zmm19, zmm27
evex_2416:
  {evex} vpord zmm9{k1}, zmm20, zmm2
evex_2417:
  {evex} vpord zmm10{k1}, zmm21, zmm9
evex_2418:
  {evex} vpord zmm11{k1}, zmm22, zmm16
evex_2419:
  {evex} vpord zmm12{k1}, zmm23, zmm23
evex_2420:
  {evex} vpord zmm13{k1}, zmm24, zmm30
evex_2421:
  {evex} vpord zmm14{k1}, zmm25, zmm5
evex_2422:
  {evex} vpord zmm15{k1}, zmm26, zmm12
evex_2423:
  {evex} vpord zmm16{k1}, zmm27, zmm19
evex_2424:
  {evex} vpord zmm17{k1}, zmm28, zmm26
evex_2425:
  {evex} vpord zmm18{k1}, zmm29, zmm1
evex_2426:
  {evex} vpord zmm19{k1}, zmm30, zmm8
evex_2427:
  {evex} vpord zmm20{k1}, zmm31, zmm15
evex_2428:
  {evex} vpord zmm21{k1}, zmm0, zmm22
evex_2429:
  {evex} vpord zmm22{k1}, zmm1, zmm29
evex_2430:
  {evex} vpord zmm23{k1}, zmm2, zmm4
evex_2431:
  {evex} vpord zmm24{k1}, zmm3, zmm11
evex_2432:
  {evex} vpord zmm25{k1}, zmm4, zmm18
evex_2433:
  {evex} vpord zmm26{k1}, zmm5, zmm25
evex_2434:
  {evex} vpord zmm27{k1}, zmm6, zmm0
evex_2435:
  {evex} vpord zmm28{k1}, zmm7, zmm7
evex_2436:
  {evex} vpord zmm29{k1}, zmm8, zmm14
evex_2437:
  {evex} vpord zmm30{k1}, zmm9, zmm21
evex_2438:
  {evex} vpord zmm31{k1}, zmm10, zmm28
evex_2439:
  {evex} vporq xmm0{k1}, xmm11, xmm3
evex_2440:
  {evex} vporq xmm7{k1}, xmm18, xmm20
evex_2441:
  {evex} vporq xmm8{k1}, xmm19, xmm27
evex_2442:
  {evex} vporq xmm15{k1}, xmm26, xmm12
evex_2443:
  {evex} vporq xmm16{k1}, xmm27, xmm19
evex_2444:
  {evex} vporq xmm23{k1}, xmm2, xmm4
evex_2445:
  {evex} vporq xmm24{k1}, xmm3, xmm11
evex_2446:
  {evex} vporq xmm31{k1}, xmm10, xmm28
evex_2447:
  {evex} vporq ymm0{k1}, ymm11, ymm3
evex_2448:
  {evex} vporq ymm7{k1}, ymm18, ymm20
evex_2449:
  {evex} vporq ymm8{k1}, ymm19, ymm27
evex_2450:
  {evex} vporq ymm15{k1}, ymm26, ymm12
evex_2451:
  {evex} vporq ymm16{k1}, ymm27, ymm19
evex_2452:
  {evex} vporq ymm23{k1}, ymm2, ymm4
evex_2453:
  {evex} vporq ymm24{k1}, ymm3, ymm11
evex_2454:
  {evex} vporq ymm31{k1}, ymm10, ymm28
evex_2455:
  {evex} vporq zmm0{k1}, zmm11, zmm3
evex_2456:
  {evex} vporq zmm1{k1}, zmm12, zmm10
evex_2457:
  {evex} vporq zmm2{k1}, zmm13, zmm17
evex_2458:
  {evex} vporq zmm3{k1}, zmm14, zmm24
evex_2459:
  {evex} vporq zmm4{k1}, zmm15, zmm31
evex_2460:
  {evex} vporq zmm5{k1}, zmm16, zmm6
evex_2461:
  {evex} vporq zmm6{k1}, zmm17, zmm13
evex_2462:
  {evex} vporq zmm7{k1}, zmm18, zmm20
evex_2463:
  {evex} vporq zmm8{k1}, zmm19, zmm27
evex_2464:
  {evex} vporq zmm9{k1}, zmm20, zmm2
evex_2465:
  {evex} vporq zmm10{k1}, zmm21, zmm9
evex_2466:
  {evex} vporq zmm11{k1}, zmm22, zmm16
evex_2467:
  {evex} vporq zmm12{k1}, zmm23, zmm23
evex_2468:
  {evex} vporq zmm13{k1}, zmm24, zmm30
evex_2469:
  {evex} vporq zmm14{k1}, zmm25, zmm5
evex_2470:
  {evex} vporq zmm15{k1}, zmm26, zmm12
evex_2471:
  {evex} vporq zmm16{k1}, zmm27, zmm19
evex_2472:
  {evex} vporq zmm17{k1}, zmm28, zmm26
evex_2473:
  {evex} vporq zmm18{k1}, zmm29, zmm1
evex_2474:
  {evex} vporq zmm19{k1}, zmm30, zmm8
evex_2475:
  {evex} vporq zmm20{k1}, zmm31, zmm15
evex_2476:
  {evex} vporq zmm21{k1}, zmm0, zmm22
evex_2477:
  {evex} vporq zmm22{k1}, zmm1, zmm29
evex_2478:
  {evex} vporq zmm23{k1}, zmm2, zmm4
evex_2479:
  {evex} vporq zmm24{k1}, zmm3, zmm11
evex_2480:
  {evex} vporq zmm25{k1}, zmm4, zmm18
evex_2481:
  {evex} vporq zmm26{k1}, zmm5, zmm25
evex_2482:
  {evex} vporq zmm27{k1}, zmm6, zmm0
evex_2483:
  {evex} vporq zmm28{k1}, zmm7, zmm7
evex_2484:
  {evex} vporq zmm29{k1}, zmm8, zmm14
evex_2485:
  {evex} vporq zmm30{k1}, zmm9, zmm21
evex_2486:
  {evex} vporq zmm31{k1}, zmm10, zmm28
evex_2487:
  {evex} vpminsd xmm0{k1}, xmm11, xmm3
evex_2488:
  {evex} vpminsd xmm7{k1}, xmm18, xmm20
evex_2489:
  {evex} vpminsd xmm8{k1}, xmm19, xmm27
evex_2490:
  {evex} vpminsd xmm15{k1}, xmm26, xmm12
evex_2491:
  {evex} vpminsd xmm16{k1}, xmm27, xmm19
evex_2492:
  {evex} vpminsd xmm23{k1}, xmm2, xmm4
evex_2493:
  {evex} vpminsd xmm24{k1}, xmm3, xmm11
evex_2494:
  {evex} vpminsd xmm31{k1}, xmm10, xmm28
evex_2495:
  {evex} vpminsd ymm0{k1}, ymm11, ymm3
evex_2496:
  {evex} vpminsd ymm7{k1}, ymm18, ymm20
evex_2497:
  {evex} vpminsd ymm8{k1}, ymm19, ymm27
evex_2498:
  {evex} vpminsd ymm15{k1}, ymm26, ymm12
evex_2499:
  {evex} vpminsd ymm16{k1}, ymm27, ymm19
evex_2500:
  {evex} vpminsd ymm23{k1}, ymm2, ymm4
evex_2501:
  {evex} vpminsd ymm24{k1}, ymm3, ymm11
evex_2502:
  {evex} vpminsd ymm31{k1}, ymm10, ymm28
evex_2503:
  {evex} vpminsd zmm0{k1}, zmm11, zmm3
evex_2504:
  {evex} vpminsd zmm1{k1}, zmm12, zmm10
evex_2505:
  {evex} vpminsd zmm2{k1}, zmm13, zmm17
evex_2506:
  {evex} vpminsd zmm3{k1}, zmm14, zmm24
evex_2507:
  {evex} vpminsd zmm4{k1}, zmm15, zmm31
evex_2508:
  {evex} vpminsd zmm5{k1}, zmm16, zmm6
evex_2509:
  {evex} vpminsd zmm6{k1}, zmm17, zmm13
evex_2510:
  {evex} vpminsd zmm7{k1}, zmm18, zmm20
evex_2511:
  {evex} vpminsd zmm8{k1}, zmm19, zmm27
evex_2512:
  {evex} vpminsd zmm9{k1}, zmm20, zmm2
evex_2513:
  {evex} vpminsd zmm10{k1}, zmm21, zmm9
evex_2514:
  {evex} vpminsd zmm11{k1}, zmm22, zmm16
evex_2515:
  {evex} vpminsd zmm12{k1}, zmm23, zmm23
evex_2516:
  {evex} vpminsd zmm13{k1}, zmm24, zmm30
evex_2517:
  {evex} vpminsd zmm14{k1}, zmm25, zmm5
evex_2518:
  {evex} vpminsd zmm15{k1}, zmm26, zmm12
evex_2519:
  {evex} vpminsd zmm16{k1}, zmm27, zmm19
evex_2520:
  {evex} vpminsd zmm17{k1}, zmm28, zmm26
evex_2521:
  {evex} vpminsd zmm18{k1}, zmm29, zmm1
evex_2522:
  {evex} vpminsd zmm19{k1}, zmm30, zmm8
evex_2523:
  {evex} vpminsd zmm20{k1}, zmm31, zmm15
evex_2524:
  {evex} vpminsd zmm21{k1}, zmm0, zmm22
evex_2525:
  {evex} vpminsd zmm22{k1}, zmm1, zmm29
evex_2526:
  {evex} vpminsd zmm23{k1}, zmm2, zmm4
evex_2527:
  {evex} vpminsd zmm24{k1}, zmm3, zmm11
evex_2528:
  {evex} vpminsd zmm25{k1}, zmm4, zmm18
evex_2529:
  {evex} vpminsd zmm26{k1}, zmm5, zmm25
evex_2530:
  {evex} vpminsd zmm27{k1}, zmm6, zmm0
evex_2531:
  {evex} vpminsd zmm28{k1}, zmm7, zmm7
evex_2532:
  {evex} vpminsd zmm29{k1}, zmm8, zmm14
evex_2533:
  {evex} vpminsd zmm30{k1}, zmm9, zmm21
evex_2534:
  {evex} vpminsd zmm31{k1}, zmm10, zmm28
evex_2535:
  {evex} vpminsq xmm0{k1}, xmm11, xmm3
evex_2536:
  {evex} vpminsq xmm7{k1}, xmm18, xmm20
evex_2537:
  {evex} vpminsq xmm8{k1}, xmm19, xmm27
evex_2538:
  {evex} vpminsq xmm15{k1}, xmm26, xmm12
evex_2539:
  {evex} vpminsq xmm16{k1}, xmm27, xmm19
evex_2540:
  {evex} vpminsq xmm23{k1}, xmm2, xmm4
evex_2541:
  {evex} vpminsq xmm24{k1}, xmm3, xmm11
evex_2542:
  {evex} vpminsq xmm31{k1}, xmm10, xmm28
evex_2543:
  {evex} vpminsq ymm0{k1}, ymm11, ymm3
evex_2544:
  {evex} vpminsq ymm7{k1}, ymm18, ymm20
evex_2545:
  {evex} vpminsq ymm8{k1}, ymm19, ymm27
evex_2546:
  {evex} vpminsq ymm15{k1}, ymm26, ymm12
evex_2547:
  {evex} vpminsq ymm16{k1}, ymm27, ymm19
evex_2548:
  {evex} vpminsq ymm23{k1}, ymm2, ymm4
evex_2549:
  {evex} vpminsq ymm24{k1}, ymm3, ymm11
evex_2550:
  {evex} vpminsq ymm31{k1}, ymm10, ymm28
evex_2551:
  {evex} vpminsq zmm0{k1}, zmm11, zmm3
evex_2552:
  {evex} vpminsq zmm1{k1}, zmm12, zmm10
evex_2553:
  {evex} vpminsq zmm2{k1}, zmm13, zmm17
evex_2554:
  {evex} vpminsq zmm3{k1}, zmm14, zmm24
evex_2555:
  {evex} vpminsq zmm4{k1}, zmm15, zmm31
evex_2556:
  {evex} vpminsq zmm5{k1}, zmm16, zmm6
evex_2557:
  {evex} vpminsq zmm6{k1}, zmm17, zmm13
evex_2558:
  {evex} vpminsq zmm7{k1}, zmm18, zmm20
evex_2559:
  {evex} vpminsq zmm8{k1}, zmm19, zmm27
evex_2560:
  {evex} vpminsq zmm9{k1}, zmm20, zmm2
evex_2561:
  {evex} vpminsq zmm10{k1}, zmm21, zmm9
evex_2562:
  {evex} vpminsq zmm11{k1}, zmm22, zmm16
evex_2563:
  {evex} vpminsq zmm12{k1}, zmm23, zmm23
evex_2564:
  {evex} vpminsq zmm13{k1}, zmm24, zmm30
evex_2565:
  {evex} vpminsq zmm14{k1}, zmm25, zmm5
evex_2566:
  {evex} vpminsq zmm15{k1}, zmm26, zmm12
evex_2567:
  {evex} vpminsq zmm16{k1}, zmm27, zmm19
evex_2568:
  {evex} vpminsq zmm17{k1}, zmm28, zmm26
evex_2569:
  {evex} vpminsq zmm18{k1}, zmm29, zmm1
evex_2570:
  {evex} vpminsq zmm19{k1}, zmm30, zmm8
evex_2571:
  {evex} vpminsq zmm20{k1}, zmm31, zmm15
evex_2572:
  {evex} vpminsq zmm21{k1}, zmm0, zmm22
evex_2573:
  {evex} vpminsq zmm22{k1}, zmm1, zmm29
evex_2574:
  {evex} vpminsq zmm23{k1}, zmm2, zmm4
evex_2575:
  {evex} vpminsq zmm24{k1}, zmm3, zmm11
evex_2576:
  {evex} vpminsq zmm25{k1}, zmm4, zmm18
evex_2577:
  {evex} vpminsq zmm26{k1}, zmm5, zmm25
evex_2578:
  {evex} vpminsq zmm27{k1}, zmm6, zmm0
evex_2579:
  {evex} vpminsq zmm28{k1}, zmm7, zmm7
evex_2580:
  {evex} vpminsq zmm29{k1}, zmm8, zmm14
evex_2581:
  {evex} vpminsq zmm30{k1}, zmm9, zmm21
evex_2582:
  {evex} vpminsq zmm31{k1}, zmm10, zmm28
evex_2583:
  {evex} vpminud xmm0{k1}, xmm11, xmm3
evex_2584:
  {evex} vpminud xmm7{k1}, xmm18, xmm20
evex_2585:
  {evex} vpminud xmm8{k1}, xmm19, xmm27
evex_2586:
  {evex} vpminud xmm15{k1}, xmm26, xmm12
evex_2587:
  {evex} vpminud xmm16{k1}, xmm27, xmm19
evex_2588:
  {evex} vpminud xmm23{k1}, xmm2, xmm4
evex_2589:
  {evex} vpminud xmm24{k1}, xmm3, xmm11
evex_2590:
  {evex} vpminud xmm31{k1}, xmm10, xmm28
evex_2591:
  {evex} vpminud ymm0{k1}, ymm11, ymm3
evex_2592:
  {evex} vpminud ymm7{k1}, ymm18, ymm20
evex_2593:
  {evex} vpminud ymm8{k1}, ymm19, ymm27
evex_2594:
  {evex} vpminud ymm15{k1}, ymm26, ymm12
evex_2595:
  {evex} vpminud ymm16{k1}, ymm27, ymm19
evex_2596:
  {evex} vpminud ymm23{k1}, ymm2, ymm4
evex_2597:
  {evex} vpminud ymm24{k1}, ymm3, ymm11
evex_2598:
  {evex} vpminud ymm31{k1}, ymm10, ymm28
evex_2599:
  {evex} vpminud zmm0{k1}, zmm11, zmm3
evex_2600:
  {evex} vpminud zmm1{k1}, zmm12, zmm10
evex_2601:
  {evex} vpminud zmm2{k1}, zmm13, zmm17
evex_2602:
  {evex} vpminud zmm3{k1}, zmm14, zmm24
evex_2603:
  {evex} vpminud zmm4{k1}, zmm15, zmm31
evex_2604:
  {evex} vpminud zmm5{k1}, zmm16, zmm6
evex_2605:
  {evex} vpminud zmm6{k1}, zmm17, zmm13
evex_2606:
  {evex} vpminud zmm7{k1}, zmm18, zmm20
evex_2607:
  {evex} vpminud zmm8{k1}, zmm19, zmm27
evex_2608:
  {evex} vpminud zmm9{k1}, zmm20, zmm2
evex_2609:
  {evex} vpminud zmm10{k1}, zmm21, zmm9
evex_2610:
  {evex} vpminud zmm11{k1}, zmm22, zmm16
evex_2611:
  {evex} vpminud zmm12{k1}, zmm23, zmm23
evex_2612:
  {evex} vpminud zmm13{k1}, zmm24, zmm30
evex_2613:
  {evex} vpminud zmm14{k1}, zmm25, zmm5
evex_2614:
  {evex} vpminud zmm15{k1}, zmm26, zmm12
evex_2615:
  {evex} vpminud zmm16{k1}, zmm27, zmm19
evex_2616:
  {evex} vpminud zmm17{k1}, zmm28, zmm26
evex_2617:
  {evex} vpminud zmm18{k1}, zmm29, zmm1
evex_2618:
  {evex} vpminud zmm19{k1}, zmm30, zmm8
evex_2619:
  {evex} vpminud zmm20{k1}, zmm31, zmm15
evex_2620:
  {evex} vpminud zmm21{k1}, zmm0, zmm22
evex_2621:
  {evex} vpminud zmm22{k1}, zmm1, zmm29
evex_2622:
  {evex} vpminud zmm23{k1}, zmm2, zmm4
evex_2623:
  {evex} vpminud zmm24{k1}, zmm3, zmm11
evex_2624:
  {evex} vpminud zmm25{k1}, zmm4, zmm18
evex_2625:
  {evex} vpminud zmm26{k1}, zmm5, zmm25
evex_2626:
  {evex} vpminud zmm27{k1}, zmm6, zmm0
evex_2627:
  {evex} vpminud zmm28{k1}, zmm7, zmm7
evex_2628:
  {evex} vpminud zmm29{k1}, zmm8, zmm14
evex_2629:
  {evex} vpminud zmm30{k1}, zmm9, zmm21
evex_2630:
  {evex} vpminud zmm31{k1}, zmm10, zmm28
evex_2631:
  {evex} vpminuq xmm0{k1}, xmm11, xmm3
evex_2632:
  {evex} vpminuq xmm7{k1}, xmm18, xmm20
evex_2633:
  {evex} vpminuq xmm8{k1}, xmm19, xmm27
evex_2634:
  {evex} vpminuq xmm15{k1}, xmm26, xmm12
evex_2635:
  {evex} vpminuq xmm16{k1}, xmm27, xmm19
evex_2636:
  {evex} vpminuq xmm23{k1}, xmm2, xmm4
evex_2637:
  {evex} vpminuq xmm24{k1}, xmm3, xmm11
evex_2638:
  {evex} vpminuq xmm31{k1}, xmm10, xmm28
evex_2639:
  {evex} vpminuq ymm0{k1}, ymm11, ymm3
evex_2640:
  {evex} vpminuq ymm7{k1}, ymm18, ymm20
evex_2641:
  {evex} vpminuq ymm8{k1}, ymm19, ymm27
evex_2642:
  {evex} vpminuq ymm15{k1}, ymm26, ymm12
evex_2643:
  {evex} vpminuq ymm16{k1}, ymm27, ymm19
evex_2644:
  {evex} vpminuq ymm23{k1}, ymm2, ymm4
evex_2645:
  {evex} vpminuq ymm24{k1}, ymm3, ymm11
evex_2646:
  {evex} vpminuq ymm31{k1}, ymm10, ymm28
evex_2647:
  {evex} vpminuq zmm0{k1}, zmm11, zmm3
evex_2648:
  {evex} vpminuq zmm1{k1}, zmm12, zmm10
evex_2649:
  {evex} vpminuq zmm2{k1}, zmm13, zmm17
evex_2650:
  {evex} vpminuq zmm3{k1}, zmm14, zmm24
evex_2651:
  {evex} vpminuq zmm4{k1}, zmm15, zmm31
evex_2652:
  {evex} vpminuq zmm5{k1}, zmm16, zmm6
evex_2653:
  {evex} vpminuq zmm6{k1}, zmm17, zmm13
evex_2654:
  {evex} vpminuq zmm7{k1}, zmm18, zmm20
evex_2655:
  {evex} vpminuq zmm8{k1}, zmm19, zmm27
evex_2656:
  {evex} vpminuq zmm9{k1}, zmm20, zmm2
evex_2657:
  {evex} vpminuq zmm10{k1}, zmm21, zmm9
evex_2658:
  {evex} vpminuq zmm11{k1}, zmm22, zmm16
evex_2659:
  {evex} vpminuq zmm12{k1}, zmm23, zmm23
evex_2660:
  {evex} vpminuq zmm13{k1}, zmm24, zmm30
evex_2661:
  {evex} vpminuq zmm14{k1}, zmm25, zmm5
evex_2662:
  {evex} vpminuq zmm15{k1}, zmm26, zmm12
evex_2663:
  {evex} vpminuq zmm16{k1}, zmm27, zmm19
evex_2664:
  {evex} vpminuq zmm17{k1}, zmm28, zmm26
evex_2665:
  {evex} vpminuq zmm18{k1}, zmm29, zmm1
evex_2666:
  {evex} vpminuq zmm19{k1}, zmm30, zmm8
evex_2667:
  {evex} vpminuq zmm20{k1}, zmm31, zmm15
evex_2668:
  {evex} vpminuq zmm21{k1}, zmm0, zmm22
evex_2669:
  {evex} vpminuq zmm22{k1}, zmm1, zmm29
evex_2670:
  {evex} vpminuq zmm23{k1}, zmm2, zmm4
evex_2671:
  {evex} vpminuq zmm24{k1}, zmm3, zmm11
evex_2672:
  {evex} vpminuq zmm25{k1}, zmm4, zmm18
evex_2673:
  {evex} vpminuq zmm26{k1}, zmm5, zmm25
evex_2674:
  {evex} vpminuq zmm27{k1}, zmm6, zmm0
evex_2675:
  {evex} vpminuq zmm28{k1}, zmm7, zmm7
evex_2676:
  {evex} vpminuq zmm29{k1}, zmm8, zmm14
evex_2677:
  {evex} vpminuq zmm30{k1}, zmm9, zmm21
evex_2678:
  {evex} vpminuq zmm31{k1}, zmm10, zmm28
evex_2679:
  {evex} vpmaxsd xmm0{k1}, xmm11, xmm3
evex_2680:
  {evex} vpmaxsd xmm7{k1}, xmm18, xmm20
evex_2681:
  {evex} vpmaxsd xmm8{k1}, xmm19, xmm27
evex_2682:
  {evex} vpmaxsd xmm15{k1}, xmm26, xmm12
evex_2683:
  {evex} vpmaxsd xmm16{k1}, xmm27, xmm19
evex_2684:
  {evex} vpmaxsd xmm23{k1}, xmm2, xmm4
evex_2685:
  {evex} vpmaxsd xmm24{k1}, xmm3, xmm11
evex_2686:
  {evex} vpmaxsd xmm31{k1}, xmm10, xmm28
evex_2687:
  {evex} vpmaxsd ymm0{k1}, ymm11, ymm3
evex_2688:
  {evex} vpmaxsd ymm7{k1}, ymm18, ymm20
evex_2689:
  {evex} vpmaxsd ymm8{k1}, ymm19, ymm27
evex_2690:
  {evex} vpmaxsd ymm15{k1}, ymm26, ymm12
evex_2691:
  {evex} vpmaxsd ymm16{k1}, ymm27, ymm19
evex_2692:
  {evex} vpmaxsd ymm23{k1}, ymm2, ymm4
evex_2693:
  {evex} vpmaxsd ymm24{k1}, ymm3, ymm11
evex_2694:
  {evex} vpmaxsd ymm31{k1}, ymm10, ymm28
evex_2695:
  {evex} vpmaxsd zmm0{k1}, zmm11, zmm3
evex_2696:
  {evex} vpmaxsd zmm1{k1}, zmm12, zmm10
evex_2697:
  {evex} vpmaxsd zmm2{k1}, zmm13, zmm17
evex_2698:
  {evex} vpmaxsd zmm3{k1}, zmm14, zmm24
evex_2699:
  {evex} vpmaxsd zmm4{k1}, zmm15, zmm31
evex_2700:
  {evex} vpmaxsd zmm5{k1}, zmm16, zmm6
evex_2701:
  {evex} vpmaxsd zmm6{k1}, zmm17, zmm13
evex_2702:
  {evex} vpmaxsd zmm7{k1}, zmm18, zmm20
evex_2703:
  {evex} vpmaxsd zmm8{k1}, zmm19, zmm27
evex_2704:
  {evex} vpmaxsd zmm9{k1}, zmm20, zmm2
evex_2705:
  {evex} vpmaxsd zmm10{k1}, zmm21, zmm9
evex_2706:
  {evex} vpmaxsd zmm11{k1}, zmm22, zmm16
evex_2707:
  {evex} vpmaxsd zmm12{k1}, zmm23, zmm23
evex_2708:
  {evex} vpmaxsd zmm13{k1}, zmm24, zmm30
evex_2709:
  {evex} vpmaxsd zmm14{k1}, zmm25, zmm5
evex_2710:
  {evex} vpmaxsd zmm15{k1}, zmm26, zmm12
evex_2711:
  {evex} vpmaxsd zmm16{k1}, zmm27, zmm19
evex_2712:
  {evex} vpmaxsd zmm17{k1}, zmm28, zmm26
evex_2713:
  {evex} vpmaxsd zmm18{k1}, zmm29, zmm1
evex_2714:
  {evex} vpmaxsd zmm19{k1}, zmm30, zmm8
evex_2715:
  {evex} vpmaxsd zmm20{k1}, zmm31, zmm15
evex_2716:
  {evex} vpmaxsd zmm21{k1}, zmm0, zmm22
evex_2717:
  {evex} vpmaxsd zmm22{k1}, zmm1, zmm29
evex_2718:
  {evex} vpmaxsd zmm23{k1}, zmm2, zmm4
evex_2719:
  {evex} vpmaxsd zmm24{k1}, zmm3, zmm11
evex_2720:
  {evex} vpmaxsd zmm25{k1}, zmm4, zmm18
evex_2721:
  {evex} vpmaxsd zmm26{k1}, zmm5, zmm25
evex_2722:
  {evex} vpmaxsd zmm27{k1}, zmm6, zmm0
evex_2723:
  {evex} vpmaxsd zmm28{k1}, zmm7, zmm7
evex_2724:
  {evex} vpmaxsd zmm29{k1}, zmm8, zmm14
evex_2725:
  {evex} vpmaxsd zmm30{k1}, zmm9, zmm21
evex_2726:
  {evex} vpmaxsd zmm31{k1}, zmm10, zmm28
evex_2727:
  {evex} vpmaxsq xmm0{k1}, xmm11, xmm3
evex_2728:
  {evex} vpmaxsq xmm7{k1}, xmm18, xmm20
evex_2729:
  {evex} vpmaxsq xmm8{k1}, xmm19, xmm27
evex_2730:
  {evex} vpmaxsq xmm15{k1}, xmm26, xmm12
evex_2731:
  {evex} vpmaxsq xmm16{k1}, xmm27, xmm19
evex_2732:
  {evex} vpmaxsq xmm23{k1}, xmm2, xmm4
evex_2733:
  {evex} vpmaxsq xmm24{k1}, xmm3, xmm11
evex_2734:
  {evex} vpmaxsq xmm31{k1}, xmm10, xmm28
evex_2735:
  {evex} vpmaxsq ymm0{k1}, ymm11, ymm3
evex_2736:
  {evex} vpmaxsq ymm7{k1}, ymm18, ymm20
evex_2737:
  {evex} vpmaxsq ymm8{k1}, ymm19, ymm27
evex_2738:
  {evex} vpmaxsq ymm15{k1}, ymm26, ymm12
evex_2739:
  {evex} vpmaxsq ymm16{k1}, ymm27, ymm19
evex_2740:
  {evex} vpmaxsq ymm23{k1}, ymm2, ymm4
evex_2741:
  {evex} vpmaxsq ymm24{k1}, ymm3, ymm11
evex_2742:
  {evex} vpmaxsq ymm31{k1}, ymm10, ymm28
evex_2743:
  {evex} vpmaxsq zmm0{k1}, zmm11, zmm3
evex_2744:
  {evex} vpmaxsq zmm1{k1}, zmm12, zmm10
evex_2745:
  {evex} vpmaxsq zmm2{k1}, zmm13, zmm17
evex_2746:
  {evex} vpmaxsq zmm3{k1}, zmm14, zmm24
evex_2747:
  {evex} vpmaxsq zmm4{k1}, zmm15, zmm31
evex_2748:
  {evex} vpmaxsq zmm5{k1}, zmm16, zmm6
evex_2749:
  {evex} vpmaxsq zmm6{k1}, zmm17, zmm13
evex_2750:
  {evex} vpmaxsq zmm7{k1}, zmm18, zmm20
evex_2751:
  {evex} vpmaxsq zmm8{k1}, zmm19, zmm27
evex_2752:
  {evex} vpmaxsq zmm9{k1}, zmm20, zmm2
evex_2753:
  {evex} vpmaxsq zmm10{k1}, zmm21, zmm9
evex_2754:
  {evex} vpmaxsq zmm11{k1}, zmm22, zmm16
evex_2755:
  {evex} vpmaxsq zmm12{k1}, zmm23, zmm23
evex_2756:
  {evex} vpmaxsq zmm13{k1}, zmm24, zmm30
evex_2757:
  {evex} vpmaxsq zmm14{k1}, zmm25, zmm5
evex_2758:
  {evex} vpmaxsq zmm15{k1}, zmm26, zmm12
evex_2759:
  {evex} vpmaxsq zmm16{k1}, zmm27, zmm19
evex_2760:
  {evex} vpmaxsq zmm17{k1}, zmm28, zmm26
evex_2761:
  {evex} vpmaxsq zmm18{k1}, zmm29, zmm1
evex_2762:
  {evex} vpmaxsq zmm19{k1}, zmm30, zmm8
evex_2763:
  {evex} vpmaxsq zmm20{k1}, zmm31, zmm15
evex_2764:
  {evex} vpmaxsq zmm21{k1}, zmm0, zmm22
evex_2765:
  {evex} vpmaxsq zmm22{k1}, zmm1, zmm29
evex_2766:
  {evex} vpmaxsq zmm23{k1}, zmm2, zmm4
evex_2767:
  {evex} vpmaxsq zmm24{k1}, zmm3, zmm11
evex_2768:
  {evex} vpmaxsq zmm25{k1}, zmm4, zmm18
evex_2769:
  {evex} vpmaxsq zmm26{k1}, zmm5, zmm25
evex_2770:
  {evex} vpmaxsq zmm27{k1}, zmm6, zmm0
evex_2771:
  {evex} vpmaxsq zmm28{k1}, zmm7, zmm7
evex_2772:
  {evex} vpmaxsq zmm29{k1}, zmm8, zmm14
evex_2773:
  {evex} vpmaxsq zmm30{k1}, zmm9, zmm21
evex_2774:
  {evex} vpmaxsq zmm31{k1}, zmm10, zmm28
evex_2775:
  {evex} vpmaxud xmm0{k1}, xmm11, xmm3
evex_2776:
  {evex} vpmaxud xmm7{k1}, xmm18, xmm20
evex_2777:
  {evex} vpmaxud xmm8{k1}, xmm19, xmm27
evex_2778:
  {evex} vpmaxud xmm15{k1}, xmm26, xmm12
evex_2779:
  {evex} vpmaxud xmm16{k1}, xmm27, xmm19
evex_2780:
  {evex} vpmaxud xmm23{k1}, xmm2, xmm4
evex_2781:
  {evex} vpmaxud xmm24{k1}, xmm3, xmm11
evex_2782:
  {evex} vpmaxud xmm31{k1}, xmm10, xmm28
evex_2783:
  {evex} vpmaxud ymm0{k1}, ymm11, ymm3
evex_2784:
  {evex} vpmaxud ymm7{k1}, ymm18, ymm20
evex_2785:
  {evex} vpmaxud ymm8{k1}, ymm19, ymm27
evex_2786:
  {evex} vpmaxud ymm15{k1}, ymm26, ymm12
evex_2787:
  {evex} vpmaxud ymm16{k1}, ymm27, ymm19
evex_2788:
  {evex} vpmaxud ymm23{k1}, ymm2, ymm4
evex_2789:
  {evex} vpmaxud ymm24{k1}, ymm3, ymm11
evex_2790:
  {evex} vpmaxud ymm31{k1}, ymm10, ymm28
evex_2791:
  {evex} vpmaxud zmm0{k1}, zmm11, zmm3
evex_2792:
  {evex} vpmaxud zmm1{k1}, zmm12, zmm10
evex_2793:
  {evex} vpmaxud zmm2{k1}, zmm13, zmm17
evex_2794:
  {evex} vpmaxud zmm3{k1}, zmm14, zmm24
evex_2795:
  {evex} vpmaxud zmm4{k1}, zmm15, zmm31
evex_2796:
  {evex} vpmaxud zmm5{k1}, zmm16, zmm6
evex_2797:
  {evex} vpmaxud zmm6{k1}, zmm17, zmm13
evex_2798:
  {evex} vpmaxud zmm7{k1}, zmm18, zmm20
evex_2799:
  {evex} vpmaxud zmm8{k1}, zmm19, zmm27
evex_2800:
  {evex} vpmaxud zmm9{k1}, zmm20, zmm2
evex_2801:
  {evex} vpmaxud zmm10{k1}, zmm21, zmm9
evex_2802:
  {evex} vpmaxud zmm11{k1}, zmm22, zmm16
evex_2803:
  {evex} vpmaxud zmm12{k1}, zmm23, zmm23
evex_2804:
  {evex} vpmaxud zmm13{k1}, zmm24, zmm30
evex_2805:
  {evex} vpmaxud zmm14{k1}, zmm25, zmm5
evex_2806:
  {evex} vpmaxud zmm15{k1}, zmm26, zmm12
evex_2807:
  {evex} vpmaxud zmm16{k1}, zmm27, zmm19
evex_2808:
  {evex} vpmaxud zmm17{k1}, zmm28, zmm26
evex_2809:
  {evex} vpmaxud zmm18{k1}, zmm29, zmm1
evex_2810:
  {evex} vpmaxud zmm19{k1}, zmm30, zmm8
evex_2811:
  {evex} vpmaxud zmm20{k1}, zmm31, zmm15
evex_2812:
  {evex} vpmaxud zmm21{k1}, zmm0, zmm22
evex_2813:
  {evex} vpmaxud zmm22{k1}, zmm1, zmm29
evex_2814:
  {evex} vpmaxud zmm23{k1}, zmm2, zmm4
evex_2815:
  {evex} vpmaxud zmm24{k1}, zmm3, zmm11
evex_2816:
  {evex} vpmaxud zmm25{k1}, zmm4, zmm18
evex_2817:
  {evex} vpmaxud zmm26{k1}, zmm5, zmm25
evex_2818:
  {evex} vpmaxud zmm27{k1}, zmm6, zmm0
evex_2819:
  {evex} vpmaxud zmm28{k1}, zmm7, zmm7
evex_2820:
  {evex} vpmaxud zmm29{k1}, zmm8, zmm14
evex_2821:
  {evex} vpmaxud zmm30{k1}, zmm9, zmm21
evex_2822:
  {evex} vpmaxud zmm31{k1}, zmm10, zmm28
evex_2823:
  {evex} vpmaxuq xmm0{k1}, xmm11, xmm3
evex_2824:
  {evex} vpmaxuq xmm7{k1}, xmm18, xmm20
evex_2825:
  {evex} vpmaxuq xmm8{k1}, xmm19, xmm27
evex_2826:
  {evex} vpmaxuq xmm15{k1}, xmm26, xmm12
evex_2827:
  {evex} vpmaxuq xmm16{k1}, xmm27, xmm19
evex_2828:
  {evex} vpmaxuq xmm23{k1}, xmm2, xmm4
evex_2829:
  {evex} vpmaxuq xmm24{k1}, xmm3, xmm11
evex_2830:
  {evex} vpmaxuq xmm31{k1}, xmm10, xmm28
evex_2831:
  {evex} vpmaxuq ymm0{k1}, ymm11, ymm3
evex_2832:
  {evex} vpmaxuq ymm7{k1}, ymm18, ymm20
evex_2833:
  {evex} vpmaxuq ymm8{k1}, ymm19, ymm27
evex_2834:
  {evex} vpmaxuq ymm15{k1}, ymm26, ymm12
evex_2835:
  {evex} vpmaxuq ymm16{k1}, ymm27, ymm19
evex_2836:
  {evex} vpmaxuq ymm23{k1}, ymm2, ymm4
evex_2837:
  {evex} vpmaxuq ymm24{k1}, ymm3, ymm11
evex_2838:
  {evex} vpmaxuq ymm31{k1}, ymm10, ymm28
evex_2839:
  {evex} vpmaxuq zmm0{k1}, zmm11, zmm3
evex_2840:
  {evex} vpmaxuq zmm1{k1}, zmm12, zmm10
evex_2841:
  {evex} vpmaxuq zmm2{k1}, zmm13, zmm17
evex_2842:
  {evex} vpmaxuq zmm3{k1}, zmm14, zmm24
evex_2843:
  {evex} vpmaxuq zmm4{k1}, zmm15, zmm31
evex_2844:
  {evex} vpmaxuq zmm5{k1}, zmm16, zmm6
evex_2845:
  {evex} vpmaxuq zmm6{k1}, zmm17, zmm13
evex_2846:
  {evex} vpmaxuq zmm7{k1}, zmm18, zmm20
evex_2847:
  {evex} vpmaxuq zmm8{k1}, zmm19, zmm27
evex_2848:
  {evex} vpmaxuq zmm9{k1}, zmm20, zmm2
evex_2849:
  {evex} vpmaxuq zmm10{k1}, zmm21, zmm9
evex_2850:
  {evex} vpmaxuq zmm11{k1}, zmm22, zmm16
evex_2851:
  {evex} vpmaxuq zmm12{k1}, zmm23, zmm23
evex_2852:
  {evex} vpmaxuq zmm13{k1}, zmm24, zmm30
evex_2853:
  {evex} vpmaxuq zmm14{k1}, zmm25, zmm5
evex_2854:
  {evex} vpmaxuq zmm15{k1}, zmm26, zmm12
evex_2855:
  {evex} vpmaxuq zmm16{k1}, zmm27, zmm19
evex_2856:
  {evex} vpmaxuq zmm17{k1}, zmm28, zmm26
evex_2857:
  {evex} vpmaxuq zmm18{k1}, zmm29, zmm1
evex_2858:
  {evex} vpmaxuq zmm19{k1}, zmm30, zmm8
evex_2859:
  {evex} vpmaxuq zmm20{k1}, zmm31, zmm15
evex_2860:
  {evex} vpmaxuq zmm21{k1}, zmm0, zmm22
evex_2861:
  {evex} vpmaxuq zmm22{k1}, zmm1, zmm29
evex_2862:
  {evex} vpmaxuq zmm23{k1}, zmm2, zmm4
evex_2863:
  {evex} vpmaxuq zmm24{k1}, zmm3, zmm11
evex_2864:
  {evex} vpmaxuq zmm25{k1}, zmm4, zmm18
evex_2865:
  {evex} vpmaxuq zmm26{k1}, zmm5, zmm25
evex_2866:
  {evex} vpmaxuq zmm27{k1}, zmm6, zmm0
evex_2867:
  {evex} vpmaxuq zmm28{k1}, zmm7, zmm7
evex_2868:
  {evex} vpmaxuq zmm29{k1}, zmm8, zmm14
evex_2869:
  {evex} vpmaxuq zmm30{k1}, zmm9, zmm21
evex_2870:
  {evex} vpmaxuq zmm31{k1}, zmm10, zmm28
evex_2871:
  {evex} vpsllvd xmm0{k1}, xmm11, xmm3
evex_2872:
  {evex} vpsllvd xmm7{k1}, xmm18, xmm20
evex_2873:
  {evex} vpsllvd xmm8{k1}, xmm19, xmm27
evex_2874:
  {evex} vpsllvd xmm15{k1}, xmm26, xmm12
evex_2875:
  {evex} vpsllvd xmm16{k1}, xmm27, xmm19
evex_2876:
  {evex} vpsllvd xmm23{k1}, xmm2, xmm4
evex_2877:
  {evex} vpsllvd xmm24{k1}, xmm3, xmm11
evex_2878:
  {evex} vpsllvd xmm31{k1}, xmm10, xmm28
evex_2879:
  {evex} vpsllvd ymm0{k1}, ymm11, ymm3
evex_2880:
  {evex} vpsllvd ymm7{k1}, ymm18, ymm20
evex_2881:
  {evex} vpsllvd ymm8{k1}, ymm19, ymm27
evex_2882:
  {evex} vpsllvd ymm15{k1}, ymm26, ymm12
evex_2883:
  {evex} vpsllvd ymm16{k1}, ymm27, ymm19
evex_2884:
  {evex} vpsllvd ymm23{k1}, ymm2, ymm4
evex_2885:
  {evex} vpsllvd ymm24{k1}, ymm3, ymm11
evex_2886:
  {evex} vpsllvd ymm31{k1}, ymm10, ymm28
evex_2887:
  {evex} vpsllvd zmm0{k1}, zmm11, zmm3
evex_2888:
  {evex} vpsllvd zmm1{k1}, zmm12, zmm10
evex_2889:
  {evex} vpsllvd zmm2{k1}, zmm13, zmm17
evex_2890:
  {evex} vpsllvd zmm3{k1}, zmm14, zmm24
evex_2891:
  {evex} vpsllvd zmm4{k1}, zmm15, zmm31
evex_2892:
  {evex} vpsllvd zmm5{k1}, zmm16, zmm6
evex_2893:
  {evex} vpsllvd zmm6{k1}, zmm17, zmm13
evex_2894:
  {evex} vpsllvd zmm7{k1}, zmm18, zmm20
evex_2895:
  {evex} vpsllvd zmm8{k1}, zmm19, zmm27
evex_2896:
  {evex} vpsllvd zmm9{k1}, zmm20, zmm2
evex_2897:
  {evex} vpsllvd zmm10{k1}, zmm21, zmm9
evex_2898:
  {evex} vpsllvd zmm11{k1}, zmm22, zmm16
evex_2899:
  {evex} vpsllvd zmm12{k1}, zmm23, zmm23
evex_2900:
  {evex} vpsllvd zmm13{k1}, zmm24, zmm30
evex_2901:
  {evex} vpsllvd zmm14{k1}, zmm25, zmm5
evex_2902:
  {evex} vpsllvd zmm15{k1}, zmm26, zmm12
evex_2903:
  {evex} vpsllvd zmm16{k1}, zmm27, zmm19
evex_2904:
  {evex} vpsllvd zmm17{k1}, zmm28, zmm26
evex_2905:
  {evex} vpsllvd zmm18{k1}, zmm29, zmm1
evex_2906:
  {evex} vpsllvd zmm19{k1}, zmm30, zmm8
evex_2907:
  {evex} vpsllvd zmm20{k1}, zmm31, zmm15
evex_2908:
  {evex} vpsllvd zmm21{k1}, zmm0, zmm22
evex_2909:
  {evex} vpsllvd zmm22{k1}, zmm1, zmm29
evex_2910:
  {evex} vpsllvd zmm23{k1}, zmm2, zmm4
evex_2911:
  {evex} vpsllvd zmm24{k1}, zmm3, zmm11
evex_2912:
  {evex} vpsllvd zmm25{k1}, zmm4, zmm18
evex_2913:
  {evex} vpsllvd zmm26{k1}, zmm5, zmm25
evex_2914:
  {evex} vpsllvd zmm27{k1}, zmm6, zmm0
evex_2915:
  {evex} vpsllvd zmm28{k1}, zmm7, zmm7
evex_2916:
  {evex} vpsllvd zmm29{k1}, zmm8, zmm14
evex_2917:
  {evex} vpsllvd zmm30{k1}, zmm9, zmm21
evex_2918:
  {evex} vpsllvd zmm31{k1}, zmm10, zmm28
evex_2919:
  {evex} vpsllvq xmm0{k1}, xmm11, xmm3
evex_2920:
  {evex} vpsllvq xmm7{k1}, xmm18, xmm20
evex_2921:
  {evex} vpsllvq xmm8{k1}, xmm19, xmm27
evex_2922:
  {evex} vpsllvq xmm15{k1}, xmm26, xmm12
evex_2923:
  {evex} vpsllvq xmm16{k1}, xmm27, xmm19
evex_2924:
  {evex} vpsllvq xmm23{k1}, xmm2, xmm4
evex_2925:
  {evex} vpsllvq xmm24{k1}, xmm3, xmm11
evex_2926:
  {evex} vpsllvq xmm31{k1}, xmm10, xmm28
evex_2927:
  {evex} vpsllvq ymm0{k1}, ymm11, ymm3
evex_2928:
  {evex} vpsllvq ymm7{k1}, ymm18, ymm20
evex_2929:
  {evex} vpsllvq ymm8{k1}, ymm19, ymm27
evex_2930:
  {evex} vpsllvq ymm15{k1}, ymm26, ymm12
evex_2931:
  {evex} vpsllvq ymm16{k1}, ymm27, ymm19
evex_2932:
  {evex} vpsllvq ymm23{k1}, ymm2, ymm4
evex_2933:
  {evex} vpsllvq ymm24{k1}, ymm3, ymm11
evex_2934:
  {evex} vpsllvq ymm31{k1}, ymm10, ymm28
evex_2935:
  {evex} vpsllvq zmm0{k1}, zmm11, zmm3
evex_2936:
  {evex} vpsllvq zmm1{k1}, zmm12, zmm10
evex_2937:
  {evex} vpsllvq zmm2{k1}, zmm13, zmm17
evex_2938:
  {evex} vpsllvq zmm3{k1}, zmm14, zmm24
evex_2939:
  {evex} vpsllvq zmm4{k1}, zmm15, zmm31
evex_2940:
  {evex} vpsllvq zmm5{k1}, zmm16, zmm6
evex_2941:
  {evex} vpsllvq zmm6{k1}, zmm17, zmm13
evex_2942:
  {evex} vpsllvq zmm7{k1}, zmm18, zmm20
evex_2943:
  {evex} vpsllvq zmm8{k1}, zmm19, zmm27
evex_2944:
  {evex} vpsllvq zmm9{k1}, zmm20, zmm2
evex_2945:
  {evex} vpsllvq zmm10{k1}, zmm21, zmm9
evex_2946:
  {evex} vpsllvq zmm11{k1}, zmm22, zmm16
evex_2947:
  {evex} vpsllvq zmm12{k1}, zmm23, zmm23
evex_2948:
  {evex} vpsllvq zmm13{k1}, zmm24, zmm30
evex_2949:
  {evex} vpsllvq zmm14{k1}, zmm25, zmm5
evex_2950:
  {evex} vpsllvq zmm15{k1}, zmm26, zmm12
evex_2951:
  {evex} vpsllvq zmm16{k1}, zmm27, zmm19
evex_2952:
  {evex} vpsllvq zmm17{k1}, zmm28, zmm26
evex_2953:
  {evex} vpsllvq zmm18{k1}, zmm29, zmm1
evex_2954:
  {evex} vpsllvq zmm19{k1}, zmm30, zmm8
evex_2955:
  {evex} vpsllvq zmm20{k1}, zmm31, zmm15
evex_2956:
  {evex} vpsllvq zmm21{k1}, zmm0, zmm22
evex_2957:
  {evex} vpsllvq zmm22{k1}, zmm1, zmm29
evex_2958:
  {evex} vpsllvq zmm23{k1}, zmm2, zmm4
evex_2959:
  {evex} vpsllvq zmm24{k1}, zmm3, zmm11
evex_2960:
  {evex} vpsllvq zmm25{k1}, zmm4, zmm18
evex_2961:
  {evex} vpsllvq zmm26{k1}, zmm5, zmm25
evex_2962:
  {evex} vpsllvq zmm27{k1}, zmm6, zmm0
evex_2963:
  {evex} vpsllvq zmm28{k1}, zmm7, zmm7
evex_2964:
  {evex} vpsllvq zmm29{k1}, zmm8, zmm14
evex_2965:
  {evex} vpsllvq zmm30{k1}, zmm9, zmm21
evex_2966:
  {evex} vpsllvq zmm31{k1}, zmm10, zmm28
evex_2967:
  {evex} vpsrlvd xmm0{k1}, xmm11, xmm3
evex_2968:
  {evex} vpsrlvd xmm7{k1}, xmm18, xmm20
evex_2969:
  {evex} vpsrlvd xmm8{k1}, xmm19, xmm27
evex_2970:
  {evex} vpsrlvd xmm15{k1}, xmm26, xmm12
evex_2971:
  {evex} vpsrlvd xmm16{k1}, xmm27, xmm19
evex_2972:
  {evex} vpsrlvd xmm23{k1}, xmm2, xmm4
evex_2973:
  {evex} vpsrlvd xmm24{k1}, xmm3, xmm11
evex_2974:
  {evex} vpsrlvd xmm31{k1}, xmm10, xmm28
evex_2975:
  {evex} vpsrlvd ymm0{k1}, ymm11, ymm3
evex_2976:
  {evex} vpsrlvd ymm7{k1}, ymm18, ymm20
evex_2977:
  {evex} vpsrlvd ymm8{k1}, ymm19, ymm27
evex_2978:
  {evex} vpsrlvd ymm15{k1}, ymm26, ymm12
evex_2979:
  {evex} vpsrlvd ymm16{k1}, ymm27, ymm19
evex_2980:
  {evex} vpsrlvd ymm23{k1}, ymm2, ymm4
evex_2981:
  {evex} vpsrlvd ymm24{k1}, ymm3, ymm11
evex_2982:
  {evex} vpsrlvd ymm31{k1}, ymm10, ymm28
evex_2983:
  {evex} vpsrlvd zmm0{k1}, zmm11, zmm3
evex_2984:
  {evex} vpsrlvd zmm1{k1}, zmm12, zmm10
evex_2985:
  {evex} vpsrlvd zmm2{k1}, zmm13, zmm17
evex_2986:
  {evex} vpsrlvd zmm3{k1}, zmm14, zmm24
evex_2987:
  {evex} vpsrlvd zmm4{k1}, zmm15, zmm31
evex_2988:
  {evex} vpsrlvd zmm5{k1}, zmm16, zmm6
evex_2989:
  {evex} vpsrlvd zmm6{k1}, zmm17, zmm13
evex_2990:
  {evex} vpsrlvd zmm7{k1}, zmm18, zmm20
evex_2991:
  {evex} vpsrlvd zmm8{k1}, zmm19, zmm27
evex_2992:
  {evex} vpsrlvd zmm9{k1}, zmm20, zmm2
evex_2993:
  {evex} vpsrlvd zmm10{k1}, zmm21, zmm9
evex_2994:
  {evex} vpsrlvd zmm11{k1}, zmm22, zmm16
evex_2995:
  {evex} vpsrlvd zmm12{k1}, zmm23, zmm23
evex_2996:
  {evex} vpsrlvd zmm13{k1}, zmm24, zmm30
evex_2997:
  {evex} vpsrlvd zmm14{k1}, zmm25, zmm5
evex_2998:
  {evex} vpsrlvd zmm15{k1}, zmm26, zmm12
evex_2999:
  {evex} vpsrlvd zmm16{k1}, zmm27, zmm19
evex_3000:
  {evex} vpsrlvd zmm17{k1}, zmm28, zmm26
evex_3001:
  {evex} vpsrlvd zmm18{k1}, zmm29, zmm1
evex_3002:
  {evex} vpsrlvd zmm19{k1}, zmm30, zmm8
evex_3003:
  {evex} vpsrlvd zmm20{k1}, zmm31, zmm15
evex_3004:
  {evex} vpsrlvd zmm21{k1}, zmm0, zmm22
evex_3005:
  {evex} vpsrlvd zmm22{k1}, zmm1, zmm29
evex_3006:
  {evex} vpsrlvd zmm23{k1}, zmm2, zmm4
evex_3007:
  {evex} vpsrlvd zmm24{k1}, zmm3, zmm11
evex_3008:
  {evex} vpsrlvd zmm25{k1}, zmm4, zmm18
evex_3009:
  {evex} vpsrlvd zmm26{k1}, zmm5, zmm25
evex_3010:
  {evex} vpsrlvd zmm27{k1}, zmm6, zmm0
evex_3011:
  {evex} vpsrlvd zmm28{k1}, zmm7, zmm7
evex_3012:
  {evex} vpsrlvd zmm29{k1}, zmm8, zmm14
evex_3013:
  {evex} vpsrlvd zmm30{k1}, zmm9, zmm21
evex_3014:
  {evex} vpsrlvd zmm31{k1}, zmm10, zmm28
evex_3015:
  {evex} vpsrlvq xmm0{k1}, xmm11, xmm3
evex_3016:
  {evex} vpsrlvq xmm7{k1}, xmm18, xmm20
evex_3017:
  {evex} vpsrlvq xmm8{k1}, xmm19, xmm27
evex_3018:
  {evex} vpsrlvq xmm15{k1}, xmm26, xmm12
evex_3019:
  {evex} vpsrlvq xmm16{k1}, xmm27, xmm19
evex_3020:
  {evex} vpsrlvq xmm23{k1}, xmm2, xmm4
evex_3021:
  {evex} vpsrlvq xmm24{k1}, xmm3, xmm11
evex_3022:
  {evex} vpsrlvq xmm31{k1}, xmm10, xmm28
evex_3023:
  {evex} vpsrlvq ymm0{k1}, ymm11, ymm3
evex_3024:
  {evex} vpsrlvq ymm7{k1}, ymm18, ymm20
evex_3025:
  {evex} vpsrlvq ymm8{k1}, ymm19, ymm27
evex_3026:
  {evex} vpsrlvq ymm15{k1}, ymm26, ymm12
evex_3027:
  {evex} vpsrlvq ymm16{k1}, ymm27, ymm19
evex_3028:
  {evex} vpsrlvq ymm23{k1}, ymm2, ymm4
evex_3029:
  {evex} vpsrlvq ymm24{k1}, ymm3, ymm11
evex_3030:
  {evex} vpsrlvq ymm31{k1}, ymm10, ymm28
evex_3031:
  {evex} vpsrlvq zmm0{k1}, zmm11, zmm3
evex_3032:
  {evex} vpsrlvq zmm1{k1}, zmm12, zmm10
evex_3033:
  {evex} vpsrlvq zmm2{k1}, zmm13, zmm17
evex_3034:
  {evex} vpsrlvq zmm3{k1}, zmm14, zmm24
evex_3035:
  {evex} vpsrlvq zmm4{k1}, zmm15, zmm31
evex_3036:
  {evex} vpsrlvq zmm5{k1}, zmm16, zmm6
evex_3037:
  {evex} vpsrlvq zmm6{k1}, zmm17, zmm13
evex_3038:
  {evex} vpsrlvq zmm7{k1}, zmm18, zmm20
evex_3039:
  {evex} vpsrlvq zmm8{k1}, zmm19, zmm27
evex_3040:
  {evex} vpsrlvq zmm9{k1}, zmm20, zmm2
evex_3041:
  {evex} vpsrlvq zmm10{k1}, zmm21, zmm9
evex_3042:
  {evex} vpsrlvq zmm11{k1}, zmm22, zmm16
evex_3043:
  {evex} vpsrlvq zmm12{k1}, zmm23, zmm23
evex_3044:
  {evex} vpsrlvq zmm13{k1}, zmm24, zmm30
evex_3045:
  {evex} vpsrlvq zmm14{k1}, zmm25, zmm5
evex_3046:
  {evex} vpsrlvq zmm15{k1}, zmm26, zmm12
evex_3047:
  {evex} vpsrlvq zmm16{k1}, zmm27, zmm19
evex_3048:
  {evex} vpsrlvq zmm17{k1}, zmm28, zmm26
evex_3049:
  {evex} vpsrlvq zmm18{k1}, zmm29, zmm1
evex_3050:
  {evex} vpsrlvq zmm19{k1}, zmm30, zmm8
evex_3051:
  {evex} vpsrlvq zmm20{k1}, zmm31, zmm15
evex_3052:
  {evex} vpsrlvq zmm21{k1}, zmm0, zmm22
evex_3053:
  {evex} vpsrlvq zmm22{k1}, zmm1, zmm29
evex_3054:
  {evex} vpsrlvq zmm23{k1}, zmm2, zmm4
evex_3055:
  {evex} vpsrlvq zmm24{k1}, zmm3, zmm11
evex_3056:
  {evex} vpsrlvq zmm25{k1}, zmm4, zmm18
evex_3057:
  {evex} vpsrlvq zmm26{k1}, zmm5, zmm25
evex_3058:
  {evex} vpsrlvq zmm27{k1}, zmm6, zmm0
evex_3059:
  {evex} vpsrlvq zmm28{k1}, zmm7, zmm7
evex_3060:
  {evex} vpsrlvq zmm29{k1}, zmm8, zmm14
evex_3061:
  {evex} vpsrlvq zmm30{k1}, zmm9, zmm21
evex_3062:
  {evex} vpsrlvq zmm31{k1}, zmm10, zmm28
evex_3063:
  {evex} vpsravd xmm0{k1}, xmm11, xmm3
evex_3064:
  {evex} vpsravd xmm7{k1}, xmm18, xmm20
evex_3065:
  {evex} vpsravd xmm8{k1}, xmm19, xmm27
evex_3066:
  {evex} vpsravd xmm15{k1}, xmm26, xmm12
evex_3067:
  {evex} vpsravd xmm16{k1}, xmm27, xmm19
evex_3068:
  {evex} vpsravd xmm23{k1}, xmm2, xmm4
evex_3069:
  {evex} vpsravd xmm24{k1}, xmm3, xmm11
evex_3070:
  {evex} vpsravd xmm31{k1}, xmm10, xmm28
evex_3071:
  {evex} vpsravd ymm0{k1}, ymm11, ymm3
evex_3072:
  {evex} vpsravd ymm7{k1}, ymm18, ymm20
evex_3073:
  {evex} vpsravd ymm8{k1}, ymm19, ymm27
evex_3074:
  {evex} vpsravd ymm15{k1}, ymm26, ymm12
evex_3075:
  {evex} vpsravd ymm16{k1}, ymm27, ymm19
evex_3076:
  {evex} vpsravd ymm23{k1}, ymm2, ymm4
evex_3077:
  {evex} vpsravd ymm24{k1}, ymm3, ymm11
evex_3078:
  {evex} vpsravd ymm31{k1}, ymm10, ymm28
evex_3079:
  {evex} vpsravd zmm0{k1}, zmm11, zmm3
evex_3080:
  {evex} vpsravd zmm1{k1}, zmm12, zmm10
evex_3081:
  {evex} vpsravd zmm2{k1}, zmm13, zmm17
evex_3082:
  {evex} vpsravd zmm3{k1}, zmm14, zmm24
evex_3083:
  {evex} vpsravd zmm4{k1}, zmm15, zmm31
evex_3084:
  {evex} vpsravd zmm5{k1}, zmm16, zmm6
evex_3085:
  {evex} vpsravd zmm6{k1}, zmm17, zmm13
evex_3086:
  {evex} vpsravd zmm7{k1}, zmm18, zmm20
evex_3087:
  {evex} vpsravd zmm8{k1}, zmm19, zmm27
evex_3088:
  {evex} vpsravd zmm9{k1}, zmm20, zmm2
evex_3089:
  {evex} vpsravd zmm10{k1}, zmm21, zmm9
evex_3090:
  {evex} vpsravd zmm11{k1}, zmm22, zmm16
evex_3091:
  {evex} vpsravd zmm12{k1}, zmm23, zmm23
evex_3092:
  {evex} vpsravd zmm13{k1}, zmm24, zmm30
evex_3093:
  {evex} vpsravd zmm14{k1}, zmm25, zmm5
evex_3094:
  {evex} vpsravd zmm15{k1}, zmm26, zmm12
evex_3095:
  {evex} vpsravd zmm16{k1}, zmm27, zmm19
evex_3096:
  {evex} vpsravd zmm17{k1}, zmm28, zmm26
evex_3097:
  {evex} vpsravd zmm18{k1}, zmm29, zmm1
evex_3098:
  {evex} vpsravd zmm19{k1}, zmm30, zmm8
evex_3099:
  {evex} vpsravd zmm20{k1}, zmm31, zmm15
evex_3100:
  {evex} vpsravd zmm21{k1}, zmm0, zmm22
evex_3101:
  {evex} vpsravd zmm22{k1}, zmm1, zmm29
evex_3102:
  {evex} vpsravd zmm23{k1}, zmm2, zmm4
evex_3103:
  {evex} vpsravd zmm24{k1}, zmm3, zmm11
evex_3104:
  {evex} vpsravd zmm25{k1}, zmm4, zmm18
evex_3105:
  {evex} vpsravd zmm26{k1}, zmm5, zmm25
evex_3106:
  {evex} vpsravd zmm27{k1}, zmm6, zmm0
evex_3107:
  {evex} vpsravd zmm28{k1}, zmm7, zmm7
evex_3108:
  {evex} vpsravd zmm29{k1}, zmm8, zmm14
evex_3109:
  {evex} vpsravd zmm30{k1}, zmm9, zmm21
evex_3110:
  {evex} vpsravd zmm31{k1}, zmm10, zmm28
evex_3111:
  {evex} vpsravq xmm0{k1}, xmm11, xmm3
evex_3112:
  {evex} vpsravq xmm7{k1}, xmm18, xmm20
evex_3113:
  {evex} vpsravq xmm8{k1}, xmm19, xmm27
evex_3114:
  {evex} vpsravq xmm15{k1}, xmm26, xmm12
evex_3115:
  {evex} vpsravq xmm16{k1}, xmm27, xmm19
evex_3116:
  {evex} vpsravq xmm23{k1}, xmm2, xmm4
evex_3117:
  {evex} vpsravq xmm24{k1}, xmm3, xmm11
evex_3118:
  {evex} vpsravq xmm31{k1}, xmm10, xmm28
evex_3119:
  {evex} vpsravq ymm0{k1}, ymm11, ymm3
evex_3120:
  {evex} vpsravq ymm7{k1}, ymm18, ymm20
evex_3121:
  {evex} vpsravq ymm8{k1}, ymm19, ymm27
evex_3122:
  {evex} vpsravq ymm15{k1}, ymm26, ymm12
evex_3123:
  {evex} vpsravq ymm16{k1}, ymm27, ymm19
evex_3124:
  {evex} vpsravq ymm23{k1}, ymm2, ymm4
evex_3125:
  {evex} vpsravq ymm24{k1}, ymm3, ymm11
evex_3126:
  {evex} vpsravq ymm31{k1}, ymm10, ymm28
evex_3127:
  {evex} vpsravq zmm0{k1}, zmm11, zmm3
evex_3128:
  {evex} vpsravq zmm1{k1}, zmm12, zmm10
evex_3129:
  {evex} vpsravq zmm2{k1}, zmm13, zmm17
evex_3130:
  {evex} vpsravq zmm3{k1}, zmm14, zmm24
evex_3131:
  {evex} vpsravq zmm4{k1}, zmm15, zmm31
evex_3132:
  {evex} vpsravq zmm5{k1}, zmm16, zmm6
evex_3133:
  {evex} vpsravq zmm6{k1}, zmm17, zmm13
evex_3134:
  {evex} vpsravq zmm7{k1}, zmm18, zmm20
evex_3135:
  {evex} vpsravq zmm8{k1}, zmm19, zmm27
evex_3136:
  {evex} vpsravq zmm9{k1}, zmm20, zmm2
evex_3137:
  {evex} vpsravq zmm10{k1}, zmm21, zmm9
evex_3138:
  {evex} vpsravq zmm11{k1}, zmm22, zmm16
evex_3139:
  {evex} vpsravq zmm12{k1}, zmm23, zmm23
evex_3140:
  {evex} vpsravq zmm13{k1}, zmm24, zmm30
evex_3141:
  {evex} vpsravq zmm14{k1}, zmm25, zmm5
evex_3142:
  {evex} vpsravq zmm15{k1}, zmm26, zmm12
evex_3143:
  {evex} vpsravq zmm16{k1}, zmm27, zmm19
evex_3144:
  {evex} vpsravq zmm17{k1}, zmm28, zmm26
evex_3145:
  {evex} vpsravq zmm18{k1}, zmm29, zmm1
evex_3146:
  {evex} vpsravq zmm19{k1}, zmm30, zmm8
evex_3147:
  {evex} vpsravq zmm20{k1}, zmm31, zmm15
evex_3148:
  {evex} vpsravq zmm21{k1}, zmm0, zmm22
evex_3149:
  {evex} vpsravq zmm22{k1}, zmm1, zmm29
evex_3150:
  {evex} vpsravq zmm23{k1}, zmm2, zmm4
evex_3151:
  {evex} vpsravq zmm24{k1}, zmm3, zmm11
evex_3152:
  {evex} vpsravq zmm25{k1}, zmm4, zmm18
evex_3153:
  {evex} vpsravq zmm26{k1}, zmm5, zmm25
evex_3154:
  {evex} vpsravq zmm27{k1}, zmm6, zmm0
evex_3155:
  {evex} vpsravq zmm28{k1}, zmm7, zmm7
evex_3156:
  {evex} vpsravq zmm29{k1}, zmm8, zmm14
evex_3157:
  {evex} vpsravq zmm30{k1}, zmm9, zmm21
evex_3158:
  {evex} vpsravq zmm31{k1}, zmm10, zmm28
evex_3159:
  {evex} vprolvd xmm0{k1}, xmm11, xmm3
evex_3160:
  {evex} vprolvd xmm7{k1}, xmm18, xmm20
evex_3161:
  {evex} vprolvd xmm8{k1}, xmm19, xmm27
evex_3162:
  {evex} vprolvd xmm15{k1}, xmm26, xmm12
evex_3163:
  {evex} vprolvd xmm16{k1}, xmm27, xmm19
evex_3164:
  {evex} vprolvd xmm23{k1}, xmm2, xmm4
evex_3165:
  {evex} vprolvd xmm24{k1}, xmm3, xmm11
evex_3166:
  {evex} vprolvd xmm31{k1}, xmm10, xmm28
evex_3167:
  {evex} vprolvd ymm0{k1}, ymm11, ymm3
evex_3168:
  {evex} vprolvd ymm7{k1}, ymm18, ymm20
evex_3169:
  {evex} vprolvd ymm8{k1}, ymm19, ymm27
evex_3170:
  {evex} vprolvd ymm15{k1}, ymm26, ymm12
evex_3171:
  {evex} vprolvd ymm16{k1}, ymm27, ymm19
evex_3172:
  {evex} vprolvd ymm23{k1}, ymm2, ymm4
evex_3173:
  {evex} vprolvd ymm24{k1}, ymm3, ymm11
evex_3174:
  {evex} vprolvd ymm31{k1}, ymm10, ymm28
evex_3175:
  {evex} vprolvd zmm0{k1}, zmm11, zmm3
evex_3176:
  {evex} vprolvd zmm1{k1}, zmm12, zmm10
evex_3177:
  {evex} vprolvd zmm2{k1}, zmm13, zmm17
evex_3178:
  {evex} vprolvd zmm3{k1}, zmm14, zmm24
evex_3179:
  {evex} vprolvd zmm4{k1}, zmm15, zmm31
evex_3180:
  {evex} vprolvd zmm5{k1}, zmm16, zmm6
evex_3181:
  {evex} vprolvd zmm6{k1}, zmm17, zmm13
evex_3182:
  {evex} vprolvd zmm7{k1}, zmm18, zmm20
evex_3183:
  {evex} vprolvd zmm8{k1}, zmm19, zmm27
evex_3184:
  {evex} vprolvd zmm9{k1}, zmm20, zmm2
evex_3185:
  {evex} vprolvd zmm10{k1}, zmm21, zmm9
evex_3186:
  {evex} vprolvd zmm11{k1}, zmm22, zmm16
evex_3187:
  {evex} vprolvd zmm12{k1}, zmm23, zmm23
evex_3188:
  {evex} vprolvd zmm13{k1}, zmm24, zmm30
evex_3189:
  {evex} vprolvd zmm14{k1}, zmm25, zmm5
evex_3190:
  {evex} vprolvd zmm15{k1}, zmm26, zmm12
evex_3191:
  {evex} vprolvd zmm16{k1}, zmm27, zmm19
evex_3192:
  {evex} vprolvd zmm17{k1}, zmm28, zmm26
evex_3193:
  {evex} vprolvd zmm18{k1}, zmm29, zmm1
evex_3194:
  {evex} vprolvd zmm19{k1}, zmm30, zmm8
evex_3195:
  {evex} vprolvd zmm20{k1}, zmm31, zmm15
evex_3196:
  {evex} vprolvd zmm21{k1}, zmm0, zmm22
evex_3197:
  {evex} vprolvd zmm22{k1}, zmm1, zmm29
evex_3198:
  {evex} vprolvd zmm23{k1}, zmm2, zmm4
evex_3199:
  {evex} vprolvd zmm24{k1}, zmm3, zmm11
evex_3200:
  {evex} vprolvd zmm25{k1}, zmm4, zmm18
evex_3201:
  {evex} vprolvd zmm26{k1}, zmm5, zmm25
evex_3202:
  {evex} vprolvd zmm27{k1}, zmm6, zmm0
evex_3203:
  {evex} vprolvd zmm28{k1}, zmm7, zmm7
evex_3204:
  {evex} vprolvd zmm29{k1}, zmm8, zmm14
evex_3205:
  {evex} vprolvd zmm30{k1}, zmm9, zmm21
evex_3206:
  {evex} vprolvd zmm31{k1}, zmm10, zmm28
evex_3207:
  {evex} vprolvq xmm0{k1}, xmm11, xmm3
evex_3208:
  {evex} vprolvq xmm7{k1}, xmm18, xmm20
evex_3209:
  {evex} vprolvq xmm8{k1}, xmm19, xmm27
evex_3210:
  {evex} vprolvq xmm15{k1}, xmm26, xmm12
evex_3211:
  {evex} vprolvq xmm16{k1}, xmm27, xmm19
evex_3212:
  {evex} vprolvq xmm23{k1}, xmm2, xmm4
evex_3213:
  {evex} vprolvq xmm24{k1}, xmm3, xmm11
evex_3214:
  {evex} vprolvq xmm31{k1}, xmm10, xmm28
evex_3215:
  {evex} vprolvq ymm0{k1}, ymm11, ymm3
evex_3216:
  {evex} vprolvq ymm7{k1}, ymm18, ymm20
evex_3217:
  {evex} vprolvq ymm8{k1}, ymm19, ymm27
evex_3218:
  {evex} vprolvq ymm15{k1}, ymm26, ymm12
evex_3219:
  {evex} vprolvq ymm16{k1}, ymm27, ymm19
evex_3220:
  {evex} vprolvq ymm23{k1}, ymm2, ymm4
evex_3221:
  {evex} vprolvq ymm24{k1}, ymm3, ymm11
evex_3222:
  {evex} vprolvq ymm31{k1}, ymm10, ymm28
evex_3223:
  {evex} vprolvq zmm0{k1}, zmm11, zmm3
evex_3224:
  {evex} vprolvq zmm1{k1}, zmm12, zmm10
evex_3225:
  {evex} vprolvq zmm2{k1}, zmm13, zmm17
evex_3226:
  {evex} vprolvq zmm3{k1}, zmm14, zmm24
evex_3227:
  {evex} vprolvq zmm4{k1}, zmm15, zmm31
evex_3228:
  {evex} vprolvq zmm5{k1}, zmm16, zmm6
evex_3229:
  {evex} vprolvq zmm6{k1}, zmm17, zmm13
evex_3230:
  {evex} vprolvq zmm7{k1}, zmm18, zmm20
evex_3231:
  {evex} vprolvq zmm8{k1}, zmm19, zmm27
evex_3232:
  {evex} vprolvq zmm9{k1}, zmm20, zmm2
evex_3233:
  {evex} vprolvq zmm10{k1}, zmm21, zmm9
evex_3234:
  {evex} vprolvq zmm11{k1}, zmm22, zmm16
evex_3235:
  {evex} vprolvq zmm12{k1}, zmm23, zmm23
evex_3236:
  {evex} vprolvq zmm13{k1}, zmm24, zmm30
evex_3237:
  {evex} vprolvq zmm14{k1}, zmm25, zmm5
evex_3238:
  {evex} vprolvq zmm15{k1}, zmm26, zmm12
evex_3239:
  {evex} vprolvq zmm16{k1}, zmm27, zmm19
evex_3240:
  {evex} vprolvq zmm17{k1}, zmm28, zmm26
evex_3241:
  {evex} vprolvq zmm18{k1}, zmm29, zmm1
evex_3242:
  {evex} vprolvq zmm19{k1}, zmm30, zmm8
evex_3243:
  {evex} vprolvq zmm20{k1}, zmm31, zmm15
evex_3244:
  {evex} vprolvq zmm21{k1}, zmm0, zmm22
evex_3245:
  {evex} vprolvq zmm22{k1}, zmm1, zmm29
evex_3246:
  {evex} vprolvq zmm23{k1}, zmm2, zmm4
evex_3247:
  {evex} vprolvq zmm24{k1}, zmm3, zmm11
evex_3248:
  {evex} vprolvq zmm25{k1}, zmm4, zmm18
evex_3249:
  {evex} vprolvq zmm26{k1}, zmm5, zmm25
evex_3250:
  {evex} vprolvq zmm27{k1}, zmm6, zmm0
evex_3251:
  {evex} vprolvq zmm28{k1}, zmm7, zmm7
evex_3252:
  {evex} vprolvq zmm29{k1}, zmm8, zmm14
evex_3253:
  {evex} vprolvq zmm30{k1}, zmm9, zmm21
evex_3254:
  {evex} vprolvq zmm31{k1}, zmm10, zmm28
evex_3255:
  {evex} vprorvd xmm0{k1}, xmm11, xmm3
evex_3256:
  {evex} vprorvd xmm7{k1}, xmm18, xmm20
evex_3257:
  {evex} vprorvd xmm8{k1}, xmm19, xmm27
evex_3258:
  {evex} vprorvd xmm15{k1}, xmm26, xmm12
evex_3259:
  {evex} vprorvd xmm16{k1}, xmm27, xmm19
evex_3260:
  {evex} vprorvd xmm23{k1}, xmm2, xmm4
evex_3261:
  {evex} vprorvd xmm24{k1}, xmm3, xmm11
evex_3262:
  {evex} vprorvd xmm31{k1}, xmm10, xmm28
evex_3263:
  {evex} vprorvd ymm0{k1}, ymm11, ymm3
evex_3264:
  {evex} vprorvd ymm7{k1}, ymm18, ymm20
evex_3265:
  {evex} vprorvd ymm8{k1}, ymm19, ymm27
evex_3266:
  {evex} vprorvd ymm15{k1}, ymm26, ymm12
evex_3267:
  {evex} vprorvd ymm16{k1}, ymm27, ymm19
evex_3268:
  {evex} vprorvd ymm23{k1}, ymm2, ymm4
evex_3269:
  {evex} vprorvd ymm24{k1}, ymm3, ymm11
evex_3270:
  {evex} vprorvd ymm31{k1}, ymm10, ymm28
evex_3271:
  {evex} vprorvd zmm0{k1}, zmm11, zmm3
evex_3272:
  {evex} vprorvd zmm1{k1}, zmm12, zmm10
evex_3273:
  {evex} vprorvd zmm2{k1}, zmm13, zmm17
evex_3274:
  {evex} vprorvd zmm3{k1}, zmm14, zmm24
evex_3275:
  {evex} vprorvd zmm4{k1}, zmm15, zmm31
evex_3276:
  {evex} vprorvd zmm5{k1}, zmm16, zmm6
evex_3277:
  {evex} vprorvd zmm6{k1}, zmm17, zmm13
evex_3278:
  {evex} vprorvd zmm7{k1}, zmm18, zmm20
evex_3279:
  {evex} vprorvd zmm8{k1}, zmm19, zmm27
evex_3280:
  {evex} vprorvd zmm9{k1}, zmm20, zmm2
evex_3281:
  {evex} vprorvd zmm10{k1}, zmm21, zmm9
evex_3282:
  {evex} vprorvd zmm11{k1}, zmm22, zmm16
evex_3283:
  {evex} vprorvd zmm12{k1}, zmm23, zmm23
evex_3284:
  {evex} vprorvd zmm13{k1}, zmm24, zmm30
evex_3285:
  {evex} vprorvd zmm14{k1}, zmm25, zmm5
evex_3286:
  {evex} vprorvd zmm15{k1}, zmm26, zmm12
evex_3287:
  {evex} vprorvd zmm16{k1}, zmm27, zmm19
evex_3288:
  {evex} vprorvd zmm17{k1}, zmm28, zmm26
evex_3289:
  {evex} vprorvd zmm18{k1}, zmm29, zmm1
evex_3290:
  {evex} vprorvd zmm19{k1}, zmm30, zmm8
evex_3291:
  {evex} vprorvd zmm20{k1}, zmm31, zmm15
evex_3292:
  {evex} vprorvd zmm21{k1}, zmm0, zmm22
evex_3293:
  {evex} vprorvd zmm22{k1}, zmm1, zmm29
evex_3294:
  {evex} vprorvd zmm23{k1}, zmm2, zmm4
evex_3295:
  {evex} vprorvd zmm24{k1}, zmm3, zmm11
evex_3296:
  {evex} vprorvd zmm25{k1}, zmm4, zmm18
evex_3297:
  {evex} vprorvd zmm26{k1}, zmm5, zmm25
evex_3298:
  {evex} vprorvd zmm27{k1}, zmm6, zmm0
evex_3299:
  {evex} vprorvd zmm28{k1}, zmm7, zmm7
evex_3300:
  {evex} vprorvd zmm29{k1}, zmm8, zmm14
evex_3301:
  {evex} vprorvd zmm30{k1}, zmm9, zmm21
evex_3302:
  {evex} vprorvd zmm31{k1}, zmm10, zmm28
evex_3303:
  {evex} vprorvq xmm0{k1}, xmm11, xmm3
evex_3304:
  {evex} vprorvq xmm7{k1}, xmm18, xmm20
evex_3305:
  {evex} vprorvq xmm8{k1}, xmm19, xmm27
evex_3306:
  {evex} vprorvq xmm15{k1}, xmm26, xmm12
evex_3307:
  {evex} vprorvq xmm16{k1}, xmm27, xmm19
evex_3308:
  {evex} vprorvq xmm23{k1}, xmm2, xmm4
evex_3309:
  {evex} vprorvq xmm24{k1}, xmm3, xmm11
evex_3310:
  {evex} vprorvq xmm31{k1}, xmm10, xmm28
evex_3311:
  {evex} vprorvq ymm0{k1}, ymm11, ymm3
evex_3312:
  {evex} vprorvq ymm7{k1}, ymm18, ymm20
evex_3313:
  {evex} vprorvq ymm8{k1}, ymm19, ymm27
evex_3314:
  {evex} vprorvq ymm15{k1}, ymm26, ymm12
evex_3315:
  {evex} vprorvq ymm16{k1}, ymm27, ymm19
evex_3316:
  {evex} vprorvq ymm23{k1}, ymm2, ymm4
evex_3317:
  {evex} vprorvq ymm24{k1}, ymm3, ymm11
evex_3318:
  {evex} vprorvq ymm31{k1}, ymm10, ymm28
evex_3319:
  {evex} vprorvq zmm0{k1}, zmm11, zmm3
evex_3320:
  {evex} vprorvq zmm1{k1}, zmm12, zmm10
evex_3321:
  {evex} vprorvq zmm2{k1}, zmm13, zmm17
evex_3322:
  {evex} vprorvq zmm3{k1}, zmm14, zmm24
evex_3323:
  {evex} vprorvq zmm4{k1}, zmm15, zmm31
evex_3324:
  {evex} vprorvq zmm5{k1}, zmm16, zmm6
evex_3325:
  {evex} vprorvq zmm6{k1}, zmm17, zmm13
evex_3326:
  {evex} vprorvq zmm7{k1}, zmm18, zmm20
evex_3327:
  {evex} vprorvq zmm8{k1}, zmm19, zmm27
evex_3328:
  {evex} vprorvq zmm9{k1}, zmm20, zmm2
evex_3329:
  {evex} vprorvq zmm10{k1}, zmm21, zmm9
evex_3330:
  {evex} vprorvq zmm11{k1}, zmm22, zmm16
evex_3331:
  {evex} vprorvq zmm12{k1}, zmm23, zmm23
evex_3332:
  {evex} vprorvq zmm13{k1}, zmm24, zmm30
evex_3333:
  {evex} vprorvq zmm14{k1}, zmm25, zmm5
evex_3334:
  {evex} vprorvq zmm15{k1}, zmm26, zmm12
evex_3335:
  {evex} vprorvq zmm16{k1}, zmm27, zmm19
evex_3336:
  {evex} vprorvq zmm17{k1}, zmm28, zmm26
evex_3337:
  {evex} vprorvq zmm18{k1}, zmm29, zmm1
evex_3338:
  {evex} vprorvq zmm19{k1}, zmm30, zmm8
evex_3339:
  {evex} vprorvq zmm20{k1}, zmm31, zmm15
evex_3340:
  {evex} vprorvq zmm21{k1}, zmm0, zmm22
evex_3341:
  {evex} vprorvq zmm22{k1}, zmm1, zmm29
evex_3342:
  {evex} vprorvq zmm23{k1}, zmm2, zmm4
evex_3343:
  {evex} vprorvq zmm24{k1}, zmm3, zmm11
evex_3344:
  {evex} vprorvq zmm25{k1}, zmm4, zmm18
evex_3345:
  {evex} vprorvq zmm26{k1}, zmm5, zmm25
evex_3346:
  {evex} vprorvq zmm27{k1}, zmm6, zmm0
evex_3347:
  {evex} vprorvq zmm28{k1}, zmm7, zmm7
evex_3348:
  {evex} vprorvq zmm29{k1}, zmm8, zmm14
evex_3349:
  {evex} vprorvq zmm30{k1}, zmm9, zmm21
evex_3350:
  {evex} vprorvq zmm31{k1}, zmm10, zmm28
evex_3351:
  {evex} vpmulld xmm0{k1}, xmm11, xmm3
evex_3352:
  {evex} vpmulld xmm7{k1}, xmm18, xmm20
evex_3353:
  {evex} vpmulld xmm8{k1}, xmm19, xmm27
evex_3354:
  {evex} vpmulld xmm15{k1}, xmm26, xmm12
evex_3355:
  {evex} vpmulld xmm16{k1}, xmm27, xmm19
evex_3356:
  {evex} vpmulld xmm23{k1}, xmm2, xmm4
evex_3357:
  {evex} vpmulld xmm24{k1}, xmm3, xmm11
evex_3358:
  {evex} vpmulld xmm31{k1}, xmm10, xmm28
evex_3359:
  {evex} vpmulld ymm0{k1}, ymm11, ymm3
evex_3360:
  {evex} vpmulld ymm7{k1}, ymm18, ymm20
evex_3361:
  {evex} vpmulld ymm8{k1}, ymm19, ymm27
evex_3362:
  {evex} vpmulld ymm15{k1}, ymm26, ymm12
evex_3363:
  {evex} vpmulld ymm16{k1}, ymm27, ymm19
evex_3364:
  {evex} vpmulld ymm23{k1}, ymm2, ymm4
evex_3365:
  {evex} vpmulld ymm24{k1}, ymm3, ymm11
evex_3366:
  {evex} vpmulld ymm31{k1}, ymm10, ymm28
evex_3367:
  {evex} vpmulld zmm0{k1}, zmm11, zmm3
evex_3368:
  {evex} vpmulld zmm1{k1}, zmm12, zmm10
evex_3369:
  {evex} vpmulld zmm2{k1}, zmm13, zmm17
evex_3370:
  {evex} vpmulld zmm3{k1}, zmm14, zmm24
evex_3371:
  {evex} vpmulld zmm4{k1}, zmm15, zmm31
evex_3372:
  {evex} vpmulld zmm5{k1}, zmm16, zmm6
evex_3373:
  {evex} vpmulld zmm6{k1}, zmm17, zmm13
evex_3374:
  {evex} vpmulld zmm7{k1}, zmm18, zmm20
evex_3375:
  {evex} vpmulld zmm8{k1}, zmm19, zmm27
evex_3376:
  {evex} vpmulld zmm9{k1}, zmm20, zmm2
evex_3377:
  {evex} vpmulld zmm10{k1}, zmm21, zmm9
evex_3378:
  {evex} vpmulld zmm11{k1}, zmm22, zmm16
evex_3379:
  {evex} vpmulld zmm12{k1}, zmm23, zmm23
evex_3380:
  {evex} vpmulld zmm13{k1}, zmm24, zmm30
evex_3381:
  {evex} vpmulld zmm14{k1}, zmm25, zmm5
evex_3382:
  {evex} vpmulld zmm15{k1}, zmm26, zmm12
evex_3383:
  {evex} vpmulld zmm16{k1}, zmm27, zmm19
evex_3384:
  {evex} vpmulld zmm17{k1}, zmm28, zmm26
evex_3385:
  {evex} vpmulld zmm18{k1}, zmm29, zmm1
evex_3386:
  {evex} vpmulld zmm19{k1}, zmm30, zmm8
evex_3387:
  {evex} vpmulld zmm20{k1}, zmm31, zmm15
evex_3388:
  {evex} vpmulld zmm21{k1}, zmm0, zmm22
evex_3389:
  {evex} vpmulld zmm22{k1}, zmm1, zmm29
evex_3390:
  {evex} vpmulld zmm23{k1}, zmm2, zmm4
evex_3391:
  {evex} vpmulld zmm24{k1}, zmm3, zmm11
evex_3392:
  {evex} vpmulld zmm25{k1}, zmm4, zmm18
evex_3393:
  {evex} vpmulld zmm26{k1}, zmm5, zmm25
evex_3394:
  {evex} vpmulld zmm27{k1}, zmm6, zmm0
evex_3395:
  {evex} vpmulld zmm28{k1}, zmm7, zmm7
evex_3396:
  {evex} vpmulld zmm29{k1}, zmm8, zmm14
evex_3397:
  {evex} vpmulld zmm30{k1}, zmm9, zmm21
evex_3398:
  {evex} vpmulld zmm31{k1}, zmm10, zmm28
evex_3399:
  {evex} vpmuldq xmm0{k1}, xmm11, xmm3
evex_3400:
  {evex} vpmuldq xmm7{k1}, xmm18, xmm20
evex_3401:
  {evex} vpmuldq xmm8{k1}, xmm19, xmm27
evex_3402:
  {evex} vpmuldq xmm15{k1}, xmm26, xmm12
evex_3403:
  {evex} vpmuldq xmm16{k1}, xmm27, xmm19
evex_3404:
  {evex} vpmuldq xmm23{k1}, xmm2, xmm4
evex_3405:
  {evex} vpmuldq xmm24{k1}, xmm3, xmm11
evex_3406:
  {evex} vpmuldq xmm31{k1}, xmm10, xmm28
evex_3407:
  {evex} vpmuldq ymm0{k1}, ymm11, ymm3
evex_3408:
  {evex} vpmuldq ymm7{k1}, ymm18, ymm20
evex_3409:
  {evex} vpmuldq ymm8{k1}, ymm19, ymm27
evex_3410:
  {evex} vpmuldq ymm15{k1}, ymm26, ymm12
evex_3411:
  {evex} vpmuldq ymm16{k1}, ymm27, ymm19
evex_3412:
  {evex} vpmuldq ymm23{k1}, ymm2, ymm4
evex_3413:
  {evex} vpmuldq ymm24{k1}, ymm3, ymm11
evex_3414:
  {evex} vpmuldq ymm31{k1}, ymm10, ymm28
evex_3415:
  {evex} vpmuldq zmm0{k1}, zmm11, zmm3
evex_3416:
  {evex} vpmuldq zmm1{k1}, zmm12, zmm10
evex_3417:
  {evex} vpmuldq zmm2{k1}, zmm13, zmm17
evex_3418:
  {evex} vpmuldq zmm3{k1}, zmm14, zmm24
evex_3419:
  {evex} vpmuldq zmm4{k1}, zmm15, zmm31
evex_3420:
  {evex} vpmuldq zmm5{k1}, zmm16, zmm6
evex_3421:
  {evex} vpmuldq zmm6{k1}, zmm17, zmm13
evex_3422:
  {evex} vpmuldq zmm7{k1}, zmm18, zmm20
evex_3423:
  {evex} vpmuldq zmm8{k1}, zmm19, zmm27
evex_3424:
  {evex} vpmuldq zmm9{k1}, zmm20, zmm2
evex_3425:
  {evex} vpmuldq zmm10{k1}, zmm21, zmm9
evex_3426:
  {evex} vpmuldq zmm11{k1}, zmm22, zmm16
evex_3427:
  {evex} vpmuldq zmm12{k1}, zmm23, zmm23
evex_3428:
  {evex} vpmuldq zmm13{k1}, zmm24, zmm30
evex_3429:
  {evex} vpmuldq zmm14{k1}, zmm25, zmm5
evex_3430:
  {evex} vpmuldq zmm15{k1}, zmm26, zmm12
evex_3431:
  {evex} vpmuldq zmm16{k1}, zmm27, zmm19
evex_3432:
  {evex} vpmuldq zmm17{k1}, zmm28, zmm26
evex_3433:
  {evex} vpmuldq zmm18{k1}, zmm29, zmm1
evex_3434:
  {evex} vpmuldq zmm19{k1}, zmm30, zmm8
evex_3435:
  {evex} vpmuldq zmm20{k1}, zmm31, zmm15
evex_3436:
  {evex} vpmuldq zmm21{k1}, zmm0, zmm22
evex_3437:
  {evex} vpmuldq zmm22{k1}, zmm1, zmm29
evex_3438:
  {evex} vpmuldq zmm23{k1}, zmm2, zmm4
evex_3439:
  {evex} vpmuldq zmm24{k1}, zmm3, zmm11
evex_3440:
  {evex} vpmuldq zmm25{k1}, zmm4, zmm18
evex_3441:
  {evex} vpmuldq zmm26{k1}, zmm5, zmm25
evex_3442:
  {evex} vpmuldq zmm27{k1}, zmm6, zmm0
evex_3443:
  {evex} vpmuldq zmm28{k1}, zmm7, zmm7
evex_3444:
  {evex} vpmuldq zmm29{k1}, zmm8, zmm14
evex_3445:
  {evex} vpmuldq zmm30{k1}, zmm9, zmm21
evex_3446:
  {evex} vpmuldq zmm31{k1}, zmm10, zmm28
evex_3447:
  {evex} vpmuludq xmm0{k1}, xmm11, xmm3
evex_3448:
  {evex} vpmuludq xmm7{k1}, xmm18, xmm20
evex_3449:
  {evex} vpmuludq xmm8{k1}, xmm19, xmm27
evex_3450:
  {evex} vpmuludq xmm15{k1}, xmm26, xmm12
evex_3451:
  {evex} vpmuludq xmm16{k1}, xmm27, xmm19
evex_3452:
  {evex} vpmuludq xmm23{k1}, xmm2, xmm4
evex_3453:
  {evex} vpmuludq xmm24{k1}, xmm3, xmm11
evex_3454:
  {evex} vpmuludq xmm31{k1}, xmm10, xmm28
evex_3455:
  {evex} vpmuludq ymm0{k1}, ymm11, ymm3
evex_3456:
  {evex} vpmuludq ymm7{k1}, ymm18, ymm20
evex_3457:
  {evex} vpmuludq ymm8{k1}, ymm19, ymm27
evex_3458:
  {evex} vpmuludq ymm15{k1}, ymm26, ymm12
evex_3459:
  {evex} vpmuludq ymm16{k1}, ymm27, ymm19
evex_3460:
  {evex} vpmuludq ymm23{k1}, ymm2, ymm4
evex_3461:
  {evex} vpmuludq ymm24{k1}, ymm3, ymm11
evex_3462:
  {evex} vpmuludq ymm31{k1}, ymm10, ymm28
evex_3463:
  {evex} vpmuludq zmm0{k1}, zmm11, zmm3
evex_3464:
  {evex} vpmuludq zmm1{k1}, zmm12, zmm10
evex_3465:
  {evex} vpmuludq zmm2{k1}, zmm13, zmm17
evex_3466:
  {evex} vpmuludq zmm3{k1}, zmm14, zmm24
evex_3467:
  {evex} vpmuludq zmm4{k1}, zmm15, zmm31
evex_3468:
  {evex} vpmuludq zmm5{k1}, zmm16, zmm6
evex_3469:
  {evex} vpmuludq zmm6{k1}, zmm17, zmm13
evex_3470:
  {evex} vpmuludq zmm7{k1}, zmm18, zmm20
evex_3471:
  {evex} vpmuludq zmm8{k1}, zmm19, zmm27
evex_3472:
  {evex} vpmuludq zmm9{k1}, zmm20, zmm2
evex_3473:
  {evex} vpmuludq zmm10{k1}, zmm21, zmm9
evex_3474:
  {evex} vpmuludq zmm11{k1}, zmm22, zmm16
evex_3475:
  {evex} vpmuludq zmm12{k1}, zmm23, zmm23
evex_3476:
  {evex} vpmuludq zmm13{k1}, zmm24, zmm30
evex_3477:
  {evex} vpmuludq zmm14{k1}, zmm25, zmm5
evex_3478:
  {evex} vpmuludq zmm15{k1}, zmm26, zmm12
evex_3479:
  {evex} vpmuludq zmm16{k1}, zmm27, zmm19
evex_3480:
  {evex} vpmuludq zmm17{k1}, zmm28, zmm26
evex_3481:
  {evex} vpmuludq zmm18{k1}, zmm29, zmm1
evex_3482:
  {evex} vpmuludq zmm19{k1}, zmm30, zmm8
evex_3483:
  {evex} vpmuludq zmm20{k1}, zmm31, zmm15
evex_3484:
  {evex} vpmuludq zmm21{k1}, zmm0, zmm22
evex_3485:
  {evex} vpmuludq zmm22{k1}, zmm1, zmm29
evex_3486:
  {evex} vpmuludq zmm23{k1}, zmm2, zmm4
evex_3487:
  {evex} vpmuludq zmm24{k1}, zmm3, zmm11
evex_3488:
  {evex} vpmuludq zmm25{k1}, zmm4, zmm18
evex_3489:
  {evex} vpmuludq zmm26{k1}, zmm5, zmm25
evex_3490:
  {evex} vpmuludq zmm27{k1}, zmm6, zmm0
evex_3491:
  {evex} vpmuludq zmm28{k1}, zmm7, zmm7
evex_3492:
  {evex} vpmuludq zmm29{k1}, zmm8, zmm14
evex_3493:
  {evex} vpmuludq zmm30{k1}, zmm9, zmm21
evex_3494:
  {evex} vpmuludq zmm31{k1}, zmm10, zmm28
evex_3495:
  {evex} vpandd xmm17{k1}, xmm18, xmm31
evex_3496:
  {evex} vpandd xmm17{k1}{z}, xmm18, xmm31
evex_3497:
  {evex} vpandd xmm17{k2}, xmm18, xmm31
evex_3498:
  {evex} vpandd xmm17{k2}{z}, xmm18, xmm31
evex_3499:
  {evex} vpandd xmm17{k3}, xmm18, xmm31
evex_3500:
  {evex} vpandd xmm17{k3}{z}, xmm18, xmm31
evex_3501:
  {evex} vpandd xmm17{k4}, xmm18, xmm31
evex_3502:
  {evex} vpandd xmm17{k4}{z}, xmm18, xmm31
evex_3503:
  {evex} vpandd xmm17{k5}, xmm18, xmm31
evex_3504:
  {evex} vpandd xmm17{k5}{z}, xmm18, xmm31
evex_3505:
  {evex} vpandd xmm17{k6}, xmm18, xmm31
evex_3506:
  {evex} vpandd xmm17{k6}{z}, xmm18, xmm31
evex_3507:
  {evex} vpandd xmm17{k7}, xmm18, xmm31
evex_3508:
  {evex} vpandd xmm17{k7}{z}, xmm18, xmm31
evex_3509:
  {evex} vpandd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3510:
  {evex} vpandd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3511:
  {evex} vpandd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3512:
  {evex} vpandd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3513:
  {evex} vpandd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3514:
  {evex} vpandd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3515:
  {evex} vpandd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3516:
  {evex} vpandd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3517:
  {evex} vpandd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3518:
  {evex} vpandd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3519:
  {evex} vpandd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3520:
  {evex} vpandd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3521:
  {evex} vpandd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3522:
  {evex} vpandd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3523:
  {evex} vpandd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3524:
  {evex} vpandd xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3525:
  {evex} vpandd xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3526:
  {evex} vpandd xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3527:
  {evex} vpandd xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3528:
  {evex} vpandd xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3529:
  {evex} vpandd xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3530:
  {evex} vpandd xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3531:
  {evex} vpandd xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3532:
  {evex} vpandd xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3533:
  {evex} vpandd xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3534:
  {evex} vpandd xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3535:
  {evex} vpandd xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3536:
  {evex} vpandd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3537:
  {evex} vpandd ymm17{k1}, ymm18, ymm31
evex_3538:
  {evex} vpandd ymm17{k1}{z}, ymm18, ymm31
evex_3539:
  {evex} vpandd ymm17{k2}, ymm18, ymm31
evex_3540:
  {evex} vpandd ymm17{k2}{z}, ymm18, ymm31
evex_3541:
  {evex} vpandd ymm17{k3}, ymm18, ymm31
evex_3542:
  {evex} vpandd ymm17{k3}{z}, ymm18, ymm31
evex_3543:
  {evex} vpandd ymm17{k4}, ymm18, ymm31
evex_3544:
  {evex} vpandd ymm17{k4}{z}, ymm18, ymm31
evex_3545:
  {evex} vpandd ymm17{k5}, ymm18, ymm31
evex_3546:
  {evex} vpandd ymm17{k5}{z}, ymm18, ymm31
evex_3547:
  {evex} vpandd ymm17{k6}, ymm18, ymm31
evex_3548:
  {evex} vpandd ymm17{k6}{z}, ymm18, ymm31
evex_3549:
  {evex} vpandd ymm17{k7}, ymm18, ymm31
evex_3550:
  {evex} vpandd ymm17{k7}{z}, ymm18, ymm31
evex_3551:
  {evex} vpandd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3552:
  {evex} vpandd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3553:
  {evex} vpandd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3554:
  {evex} vpandd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3555:
  {evex} vpandd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3556:
  {evex} vpandd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3557:
  {evex} vpandd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3558:
  {evex} vpandd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3559:
  {evex} vpandd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3560:
  {evex} vpandd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3561:
  {evex} vpandd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3562:
  {evex} vpandd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3563:
  {evex} vpandd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3564:
  {evex} vpandd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3565:
  {evex} vpandd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3566:
  {evex} vpandd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3567:
  {evex} vpandd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3568:
  {evex} vpandd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3569:
  {evex} vpandd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3570:
  {evex} vpandd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3571:
  {evex} vpandd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3572:
  {evex} vpandd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3573:
  {evex} vpandd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3574:
  {evex} vpandd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3575:
  {evex} vpandd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3576:
  {evex} vpandd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3577:
  {evex} vpandd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3578:
  {evex} vpandd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3579:
  {evex} vpandd zmm17{k1}, zmm18, zmm31
evex_3580:
  {evex} vpandd zmm17{k1}{z}, zmm18, zmm31
evex_3581:
  {evex} vpandd zmm17{k2}, zmm18, zmm31
evex_3582:
  {evex} vpandd zmm17{k2}{z}, zmm18, zmm31
evex_3583:
  {evex} vpandd zmm17{k3}, zmm18, zmm31
evex_3584:
  {evex} vpandd zmm17{k3}{z}, zmm18, zmm31
evex_3585:
  {evex} vpandd zmm17{k4}, zmm18, zmm31
evex_3586:
  {evex} vpandd zmm17{k4}{z}, zmm18, zmm31
evex_3587:
  {evex} vpandd zmm17{k5}, zmm18, zmm31
evex_3588:
  {evex} vpandd zmm17{k5}{z}, zmm18, zmm31
evex_3589:
  {evex} vpandd zmm17{k6}, zmm18, zmm31
evex_3590:
  {evex} vpandd zmm17{k6}{z}, zmm18, zmm31
evex_3591:
  {evex} vpandd zmm17{k7}, zmm18, zmm31
evex_3592:
  {evex} vpandd zmm17{k7}{z}, zmm18, zmm31
evex_3593:
  {evex} vpandd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3594:
  {evex} vpandd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3595:
  {evex} vpandd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3596:
  {evex} vpandd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3597:
  {evex} vpandd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3598:
  {evex} vpandd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3599:
  {evex} vpandd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3600:
  {evex} vpandd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3601:
  {evex} vpandd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3602:
  {evex} vpandd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3603:
  {evex} vpandd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3604:
  {evex} vpandd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3605:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3606:
  {evex} vpandd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3607:
  {evex} vpandd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3608:
  {evex} vpandd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3609:
  {evex} vpandd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3610:
  {evex} vpandd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3611:
  {evex} vpandd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3612:
  {evex} vpandd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3613:
  {evex} vpandd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3614:
  {evex} vpandd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3615:
  {evex} vpandd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3616:
  {evex} vpandd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3617:
  {evex} vpandd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3618:
  {evex} vpandd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3619:
  {evex} vpandd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3620:
  {evex} vpandd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3621:
  {evex} vpandq xmm17{k1}, xmm18, xmm31
evex_3622:
  {evex} vpandq xmm17{k1}{z}, xmm18, xmm31
evex_3623:
  {evex} vpandq xmm17{k2}, xmm18, xmm31
evex_3624:
  {evex} vpandq xmm17{k2}{z}, xmm18, xmm31
evex_3625:
  {evex} vpandq xmm17{k3}, xmm18, xmm31
evex_3626:
  {evex} vpandq xmm17{k3}{z}, xmm18, xmm31
evex_3627:
  {evex} vpandq xmm17{k4}, xmm18, xmm31
evex_3628:
  {evex} vpandq xmm17{k4}{z}, xmm18, xmm31
evex_3629:
  {evex} vpandq xmm17{k5}, xmm18, xmm31
evex_3630:
  {evex} vpandq xmm17{k5}{z}, xmm18, xmm31
evex_3631:
  {evex} vpandq xmm17{k6}, xmm18, xmm31
evex_3632:
  {evex} vpandq xmm17{k6}{z}, xmm18, xmm31
evex_3633:
  {evex} vpandq xmm17{k7}, xmm18, xmm31
evex_3634:
  {evex} vpandq xmm17{k7}{z}, xmm18, xmm31
evex_3635:
  {evex} vpandq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3636:
  {evex} vpandq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3637:
  {evex} vpandq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3638:
  {evex} vpandq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3639:
  {evex} vpandq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3640:
  {evex} vpandq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3641:
  {evex} vpandq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3642:
  {evex} vpandq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3643:
  {evex} vpandq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3644:
  {evex} vpandq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3645:
  {evex} vpandq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3646:
  {evex} vpandq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3647:
  {evex} vpandq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3648:
  {evex} vpandq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3649:
  {evex} vpandq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3650:
  {evex} vpandq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3651:
  {evex} vpandq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3652:
  {evex} vpandq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3653:
  {evex} vpandq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3654:
  {evex} vpandq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3655:
  {evex} vpandq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3656:
  {evex} vpandq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3657:
  {evex} vpandq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3658:
  {evex} vpandq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3659:
  {evex} vpandq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3660:
  {evex} vpandq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3661:
  {evex} vpandq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3662:
  {evex} vpandq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3663:
  {evex} vpandq ymm17{k1}, ymm18, ymm31
evex_3664:
  {evex} vpandq ymm17{k1}{z}, ymm18, ymm31
evex_3665:
  {evex} vpandq ymm17{k2}, ymm18, ymm31
evex_3666:
  {evex} vpandq ymm17{k2}{z}, ymm18, ymm31
evex_3667:
  {evex} vpandq ymm17{k3}, ymm18, ymm31
evex_3668:
  {evex} vpandq ymm17{k3}{z}, ymm18, ymm31
evex_3669:
  {evex} vpandq ymm17{k4}, ymm18, ymm31
evex_3670:
  {evex} vpandq ymm17{k4}{z}, ymm18, ymm31
evex_3671:
  {evex} vpandq ymm17{k5}, ymm18, ymm31
evex_3672:
  {evex} vpandq ymm17{k5}{z}, ymm18, ymm31
evex_3673:
  {evex} vpandq ymm17{k6}, ymm18, ymm31
evex_3674:
  {evex} vpandq ymm17{k6}{z}, ymm18, ymm31
evex_3675:
  {evex} vpandq ymm17{k7}, ymm18, ymm31
evex_3676:
  {evex} vpandq ymm17{k7}{z}, ymm18, ymm31
evex_3677:
  {evex} vpandq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3678:
  {evex} vpandq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3679:
  {evex} vpandq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3680:
  {evex} vpandq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3681:
  {evex} vpandq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3682:
  {evex} vpandq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3683:
  {evex} vpandq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3684:
  {evex} vpandq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3685:
  {evex} vpandq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3686:
  {evex} vpandq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3687:
  {evex} vpandq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3688:
  {evex} vpandq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3689:
  {evex} vpandq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3690:
  {evex} vpandq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3691:
  {evex} vpandq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3692:
  {evex} vpandq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3693:
  {evex} vpandq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3694:
  {evex} vpandq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3695:
  {evex} vpandq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3696:
  {evex} vpandq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3697:
  {evex} vpandq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3698:
  {evex} vpandq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3699:
  {evex} vpandq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3700:
  {evex} vpandq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3701:
  {evex} vpandq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3702:
  {evex} vpandq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3703:
  {evex} vpandq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3704:
  {evex} vpandq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3705:
  {evex} vpandq zmm17{k1}, zmm18, zmm31
evex_3706:
  {evex} vpandq zmm17{k1}{z}, zmm18, zmm31
evex_3707:
  {evex} vpandq zmm17{k2}, zmm18, zmm31
evex_3708:
  {evex} vpandq zmm17{k2}{z}, zmm18, zmm31
evex_3709:
  {evex} vpandq zmm17{k3}, zmm18, zmm31
evex_3710:
  {evex} vpandq zmm17{k3}{z}, zmm18, zmm31
evex_3711:
  {evex} vpandq zmm17{k4}, zmm18, zmm31
evex_3712:
  {evex} vpandq zmm17{k4}{z}, zmm18, zmm31
evex_3713:
  {evex} vpandq zmm17{k5}, zmm18, zmm31
evex_3714:
  {evex} vpandq zmm17{k5}{z}, zmm18, zmm31
evex_3715:
  {evex} vpandq zmm17{k6}, zmm18, zmm31
evex_3716:
  {evex} vpandq zmm17{k6}{z}, zmm18, zmm31
evex_3717:
  {evex} vpandq zmm17{k7}, zmm18, zmm31
evex_3718:
  {evex} vpandq zmm17{k7}{z}, zmm18, zmm31
evex_3719:
  {evex} vpandq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3720:
  {evex} vpandq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3721:
  {evex} vpandq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3722:
  {evex} vpandq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3723:
  {evex} vpandq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3724:
  {evex} vpandq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3725:
  {evex} vpandq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3726:
  {evex} vpandq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3727:
  {evex} vpandq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3728:
  {evex} vpandq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3729:
  {evex} vpandq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3730:
  {evex} vpandq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3731:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3732:
  {evex} vpandq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3733:
  {evex} vpandq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3734:
  {evex} vpandq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3735:
  {evex} vpandq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3736:
  {evex} vpandq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3737:
  {evex} vpandq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3738:
  {evex} vpandq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3739:
  {evex} vpandq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3740:
  {evex} vpandq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3741:
  {evex} vpandq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3742:
  {evex} vpandq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3743:
  {evex} vpandq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3744:
  {evex} vpandq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3745:
  {evex} vpandq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3746:
  {evex} vpandq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3747:
  {evex} vpandnd xmm17{k1}, xmm18, xmm31
evex_3748:
  {evex} vpandnd xmm17{k1}{z}, xmm18, xmm31
evex_3749:
  {evex} vpandnd xmm17{k2}, xmm18, xmm31
evex_3750:
  {evex} vpandnd xmm17{k2}{z}, xmm18, xmm31
evex_3751:
  {evex} vpandnd xmm17{k3}, xmm18, xmm31
evex_3752:
  {evex} vpandnd xmm17{k3}{z}, xmm18, xmm31
evex_3753:
  {evex} vpandnd xmm17{k4}, xmm18, xmm31
evex_3754:
  {evex} vpandnd xmm17{k4}{z}, xmm18, xmm31
evex_3755:
  {evex} vpandnd xmm17{k5}, xmm18, xmm31
evex_3756:
  {evex} vpandnd xmm17{k5}{z}, xmm18, xmm31
evex_3757:
  {evex} vpandnd xmm17{k6}, xmm18, xmm31
evex_3758:
  {evex} vpandnd xmm17{k6}{z}, xmm18, xmm31
evex_3759:
  {evex} vpandnd xmm17{k7}, xmm18, xmm31
evex_3760:
  {evex} vpandnd xmm17{k7}{z}, xmm18, xmm31
evex_3761:
  {evex} vpandnd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3762:
  {evex} vpandnd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3763:
  {evex} vpandnd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3764:
  {evex} vpandnd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3765:
  {evex} vpandnd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3766:
  {evex} vpandnd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3767:
  {evex} vpandnd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3768:
  {evex} vpandnd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3769:
  {evex} vpandnd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3770:
  {evex} vpandnd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3771:
  {evex} vpandnd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3772:
  {evex} vpandnd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3773:
  {evex} vpandnd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3774:
  {evex} vpandnd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3775:
  {evex} vpandnd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3776:
  {evex} vpandnd xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3777:
  {evex} vpandnd xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3778:
  {evex} vpandnd xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3779:
  {evex} vpandnd xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3780:
  {evex} vpandnd xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3781:
  {evex} vpandnd xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3782:
  {evex} vpandnd xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3783:
  {evex} vpandnd xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3784:
  {evex} vpandnd xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3785:
  {evex} vpandnd xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3786:
  {evex} vpandnd xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3787:
  {evex} vpandnd xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3788:
  {evex} vpandnd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_3789:
  {evex} vpandnd ymm17{k1}, ymm18, ymm31
evex_3790:
  {evex} vpandnd ymm17{k1}{z}, ymm18, ymm31
evex_3791:
  {evex} vpandnd ymm17{k2}, ymm18, ymm31
evex_3792:
  {evex} vpandnd ymm17{k2}{z}, ymm18, ymm31
evex_3793:
  {evex} vpandnd ymm17{k3}, ymm18, ymm31
evex_3794:
  {evex} vpandnd ymm17{k3}{z}, ymm18, ymm31
evex_3795:
  {evex} vpandnd ymm17{k4}, ymm18, ymm31
evex_3796:
  {evex} vpandnd ymm17{k4}{z}, ymm18, ymm31
evex_3797:
  {evex} vpandnd ymm17{k5}, ymm18, ymm31
evex_3798:
  {evex} vpandnd ymm17{k5}{z}, ymm18, ymm31
evex_3799:
  {evex} vpandnd ymm17{k6}, ymm18, ymm31
evex_3800:
  {evex} vpandnd ymm17{k6}{z}, ymm18, ymm31
evex_3801:
  {evex} vpandnd ymm17{k7}, ymm18, ymm31
evex_3802:
  {evex} vpandnd ymm17{k7}{z}, ymm18, ymm31
evex_3803:
  {evex} vpandnd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3804:
  {evex} vpandnd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3805:
  {evex} vpandnd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3806:
  {evex} vpandnd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3807:
  {evex} vpandnd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3808:
  {evex} vpandnd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3809:
  {evex} vpandnd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3810:
  {evex} vpandnd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3811:
  {evex} vpandnd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3812:
  {evex} vpandnd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3813:
  {evex} vpandnd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3814:
  {evex} vpandnd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3815:
  {evex} vpandnd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3816:
  {evex} vpandnd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3817:
  {evex} vpandnd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3818:
  {evex} vpandnd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3819:
  {evex} vpandnd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3820:
  {evex} vpandnd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3821:
  {evex} vpandnd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3822:
  {evex} vpandnd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3823:
  {evex} vpandnd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3824:
  {evex} vpandnd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3825:
  {evex} vpandnd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3826:
  {evex} vpandnd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3827:
  {evex} vpandnd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3828:
  {evex} vpandnd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3829:
  {evex} vpandnd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3830:
  {evex} vpandnd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_3831:
  {evex} vpandnd zmm17{k1}, zmm18, zmm31
evex_3832:
  {evex} vpandnd zmm17{k1}{z}, zmm18, zmm31
evex_3833:
  {evex} vpandnd zmm17{k2}, zmm18, zmm31
evex_3834:
  {evex} vpandnd zmm17{k2}{z}, zmm18, zmm31
evex_3835:
  {evex} vpandnd zmm17{k3}, zmm18, zmm31
evex_3836:
  {evex} vpandnd zmm17{k3}{z}, zmm18, zmm31
evex_3837:
  {evex} vpandnd zmm17{k4}, zmm18, zmm31
evex_3838:
  {evex} vpandnd zmm17{k4}{z}, zmm18, zmm31
evex_3839:
  {evex} vpandnd zmm17{k5}, zmm18, zmm31
evex_3840:
  {evex} vpandnd zmm17{k5}{z}, zmm18, zmm31
evex_3841:
  {evex} vpandnd zmm17{k6}, zmm18, zmm31
evex_3842:
  {evex} vpandnd zmm17{k6}{z}, zmm18, zmm31
evex_3843:
  {evex} vpandnd zmm17{k7}, zmm18, zmm31
evex_3844:
  {evex} vpandnd zmm17{k7}{z}, zmm18, zmm31
evex_3845:
  {evex} vpandnd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3846:
  {evex} vpandnd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3847:
  {evex} vpandnd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3848:
  {evex} vpandnd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3849:
  {evex} vpandnd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3850:
  {evex} vpandnd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3851:
  {evex} vpandnd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3852:
  {evex} vpandnd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3853:
  {evex} vpandnd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3854:
  {evex} vpandnd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3855:
  {evex} vpandnd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3856:
  {evex} vpandnd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3857:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3858:
  {evex} vpandnd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3859:
  {evex} vpandnd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3860:
  {evex} vpandnd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3861:
  {evex} vpandnd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3862:
  {evex} vpandnd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3863:
  {evex} vpandnd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3864:
  {evex} vpandnd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3865:
  {evex} vpandnd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3866:
  {evex} vpandnd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3867:
  {evex} vpandnd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3868:
  {evex} vpandnd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3869:
  {evex} vpandnd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3870:
  {evex} vpandnd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3871:
  {evex} vpandnd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3872:
  {evex} vpandnd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_3873:
  {evex} vpandnq xmm17{k1}, xmm18, xmm31
evex_3874:
  {evex} vpandnq xmm17{k1}{z}, xmm18, xmm31
evex_3875:
  {evex} vpandnq xmm17{k2}, xmm18, xmm31
evex_3876:
  {evex} vpandnq xmm17{k2}{z}, xmm18, xmm31
evex_3877:
  {evex} vpandnq xmm17{k3}, xmm18, xmm31
evex_3878:
  {evex} vpandnq xmm17{k3}{z}, xmm18, xmm31
evex_3879:
  {evex} vpandnq xmm17{k4}, xmm18, xmm31
evex_3880:
  {evex} vpandnq xmm17{k4}{z}, xmm18, xmm31
evex_3881:
  {evex} vpandnq xmm17{k5}, xmm18, xmm31
evex_3882:
  {evex} vpandnq xmm17{k5}{z}, xmm18, xmm31
evex_3883:
  {evex} vpandnq xmm17{k6}, xmm18, xmm31
evex_3884:
  {evex} vpandnq xmm17{k6}{z}, xmm18, xmm31
evex_3885:
  {evex} vpandnq xmm17{k7}, xmm18, xmm31
evex_3886:
  {evex} vpandnq xmm17{k7}{z}, xmm18, xmm31
evex_3887:
  {evex} vpandnq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3888:
  {evex} vpandnq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3889:
  {evex} vpandnq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3890:
  {evex} vpandnq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3891:
  {evex} vpandnq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3892:
  {evex} vpandnq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3893:
  {evex} vpandnq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3894:
  {evex} vpandnq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3895:
  {evex} vpandnq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3896:
  {evex} vpandnq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3897:
  {evex} vpandnq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3898:
  {evex} vpandnq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3899:
  {evex} vpandnq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3900:
  {evex} vpandnq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_3901:
  {evex} vpandnq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3902:
  {evex} vpandnq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3903:
  {evex} vpandnq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3904:
  {evex} vpandnq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3905:
  {evex} vpandnq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3906:
  {evex} vpandnq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3907:
  {evex} vpandnq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3908:
  {evex} vpandnq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3909:
  {evex} vpandnq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3910:
  {evex} vpandnq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3911:
  {evex} vpandnq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3912:
  {evex} vpandnq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3913:
  {evex} vpandnq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3914:
  {evex} vpandnq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_3915:
  {evex} vpandnq ymm17{k1}, ymm18, ymm31
evex_3916:
  {evex} vpandnq ymm17{k1}{z}, ymm18, ymm31
evex_3917:
  {evex} vpandnq ymm17{k2}, ymm18, ymm31
evex_3918:
  {evex} vpandnq ymm17{k2}{z}, ymm18, ymm31
evex_3919:
  {evex} vpandnq ymm17{k3}, ymm18, ymm31
evex_3920:
  {evex} vpandnq ymm17{k3}{z}, ymm18, ymm31
evex_3921:
  {evex} vpandnq ymm17{k4}, ymm18, ymm31
evex_3922:
  {evex} vpandnq ymm17{k4}{z}, ymm18, ymm31
evex_3923:
  {evex} vpandnq ymm17{k5}, ymm18, ymm31
evex_3924:
  {evex} vpandnq ymm17{k5}{z}, ymm18, ymm31
evex_3925:
  {evex} vpandnq ymm17{k6}, ymm18, ymm31
evex_3926:
  {evex} vpandnq ymm17{k6}{z}, ymm18, ymm31
evex_3927:
  {evex} vpandnq ymm17{k7}, ymm18, ymm31
evex_3928:
  {evex} vpandnq ymm17{k7}{z}, ymm18, ymm31
evex_3929:
  {evex} vpandnq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3930:
  {evex} vpandnq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3931:
  {evex} vpandnq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3932:
  {evex} vpandnq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3933:
  {evex} vpandnq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3934:
  {evex} vpandnq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3935:
  {evex} vpandnq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3936:
  {evex} vpandnq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3937:
  {evex} vpandnq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3938:
  {evex} vpandnq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3939:
  {evex} vpandnq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3940:
  {evex} vpandnq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3941:
  {evex} vpandnq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3942:
  {evex} vpandnq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_3943:
  {evex} vpandnq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3944:
  {evex} vpandnq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3945:
  {evex} vpandnq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3946:
  {evex} vpandnq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3947:
  {evex} vpandnq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3948:
  {evex} vpandnq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3949:
  {evex} vpandnq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3950:
  {evex} vpandnq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3951:
  {evex} vpandnq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3952:
  {evex} vpandnq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3953:
  {evex} vpandnq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3954:
  {evex} vpandnq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3955:
  {evex} vpandnq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3956:
  {evex} vpandnq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_3957:
  {evex} vpandnq zmm17{k1}, zmm18, zmm31
evex_3958:
  {evex} vpandnq zmm17{k1}{z}, zmm18, zmm31
evex_3959:
  {evex} vpandnq zmm17{k2}, zmm18, zmm31
evex_3960:
  {evex} vpandnq zmm17{k2}{z}, zmm18, zmm31
evex_3961:
  {evex} vpandnq zmm17{k3}, zmm18, zmm31
evex_3962:
  {evex} vpandnq zmm17{k3}{z}, zmm18, zmm31
evex_3963:
  {evex} vpandnq zmm17{k4}, zmm18, zmm31
evex_3964:
  {evex} vpandnq zmm17{k4}{z}, zmm18, zmm31
evex_3965:
  {evex} vpandnq zmm17{k5}, zmm18, zmm31
evex_3966:
  {evex} vpandnq zmm17{k5}{z}, zmm18, zmm31
evex_3967:
  {evex} vpandnq zmm17{k6}, zmm18, zmm31
evex_3968:
  {evex} vpandnq zmm17{k6}{z}, zmm18, zmm31
evex_3969:
  {evex} vpandnq zmm17{k7}, zmm18, zmm31
evex_3970:
  {evex} vpandnq zmm17{k7}{z}, zmm18, zmm31
evex_3971:
  {evex} vpandnq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3972:
  {evex} vpandnq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3973:
  {evex} vpandnq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3974:
  {evex} vpandnq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3975:
  {evex} vpandnq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3976:
  {evex} vpandnq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3977:
  {evex} vpandnq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3978:
  {evex} vpandnq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3979:
  {evex} vpandnq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3980:
  {evex} vpandnq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3981:
  {evex} vpandnq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3982:
  {evex} vpandnq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3983:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3984:
  {evex} vpandnq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_3985:
  {evex} vpandnq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3986:
  {evex} vpandnq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3987:
  {evex} vpandnq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3988:
  {evex} vpandnq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3989:
  {evex} vpandnq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3990:
  {evex} vpandnq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3991:
  {evex} vpandnq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3992:
  {evex} vpandnq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3993:
  {evex} vpandnq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3994:
  {evex} vpandnq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3995:
  {evex} vpandnq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3996:
  {evex} vpandnq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3997:
  {evex} vpandnq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3998:
  {evex} vpandnq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_3999:
  {evex} vpord xmm17{k1}, xmm18, xmm31
evex_4000:
  {evex} vpord xmm17{k1}{z}, xmm18, xmm31
evex_4001:
  {evex} vpord xmm17{k2}, xmm18, xmm31
evex_4002:
  {evex} vpord xmm17{k2}{z}, xmm18, xmm31
evex_4003:
  {evex} vpord xmm17{k3}, xmm18, xmm31
evex_4004:
  {evex} vpord xmm17{k3}{z}, xmm18, xmm31
evex_4005:
  {evex} vpord xmm17{k4}, xmm18, xmm31
evex_4006:
  {evex} vpord xmm17{k4}{z}, xmm18, xmm31
evex_4007:
  {evex} vpord xmm17{k5}, xmm18, xmm31
evex_4008:
  {evex} vpord xmm17{k5}{z}, xmm18, xmm31
evex_4009:
  {evex} vpord xmm17{k6}, xmm18, xmm31
evex_4010:
  {evex} vpord xmm17{k6}{z}, xmm18, xmm31
evex_4011:
  {evex} vpord xmm17{k7}, xmm18, xmm31
evex_4012:
  {evex} vpord xmm17{k7}{z}, xmm18, xmm31
evex_4013:
  {evex} vpord xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4014:
  {evex} vpord xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4015:
  {evex} vpord xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4016:
  {evex} vpord xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4017:
  {evex} vpord xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4018:
  {evex} vpord xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4019:
  {evex} vpord xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4020:
  {evex} vpord xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4021:
  {evex} vpord xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4022:
  {evex} vpord xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4023:
  {evex} vpord xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4024:
  {evex} vpord xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4025:
  {evex} vpord xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4026:
  {evex} vpord xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4027:
  {evex} vpord xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4028:
  {evex} vpord xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4029:
  {evex} vpord xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4030:
  {evex} vpord xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4031:
  {evex} vpord xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4032:
  {evex} vpord xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4033:
  {evex} vpord xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4034:
  {evex} vpord xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4035:
  {evex} vpord xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4036:
  {evex} vpord xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4037:
  {evex} vpord xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4038:
  {evex} vpord xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4039:
  {evex} vpord xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4040:
  {evex} vpord xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4041:
  {evex} vpord ymm17{k1}, ymm18, ymm31
evex_4042:
  {evex} vpord ymm17{k1}{z}, ymm18, ymm31
evex_4043:
  {evex} vpord ymm17{k2}, ymm18, ymm31
evex_4044:
  {evex} vpord ymm17{k2}{z}, ymm18, ymm31
evex_4045:
  {evex} vpord ymm17{k3}, ymm18, ymm31
evex_4046:
  {evex} vpord ymm17{k3}{z}, ymm18, ymm31
evex_4047:
  {evex} vpord ymm17{k4}, ymm18, ymm31
evex_4048:
  {evex} vpord ymm17{k4}{z}, ymm18, ymm31
evex_4049:
  {evex} vpord ymm17{k5}, ymm18, ymm31
evex_4050:
  {evex} vpord ymm17{k5}{z}, ymm18, ymm31
evex_4051:
  {evex} vpord ymm17{k6}, ymm18, ymm31
evex_4052:
  {evex} vpord ymm17{k6}{z}, ymm18, ymm31
evex_4053:
  {evex} vpord ymm17{k7}, ymm18, ymm31
evex_4054:
  {evex} vpord ymm17{k7}{z}, ymm18, ymm31
evex_4055:
  {evex} vpord ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4056:
  {evex} vpord ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4057:
  {evex} vpord ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4058:
  {evex} vpord ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4059:
  {evex} vpord ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4060:
  {evex} vpord ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4061:
  {evex} vpord ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4062:
  {evex} vpord ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4063:
  {evex} vpord ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4064:
  {evex} vpord ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4065:
  {evex} vpord ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4066:
  {evex} vpord ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4067:
  {evex} vpord ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4068:
  {evex} vpord ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4069:
  {evex} vpord ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4070:
  {evex} vpord ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4071:
  {evex} vpord ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4072:
  {evex} vpord ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4073:
  {evex} vpord ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4074:
  {evex} vpord ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4075:
  {evex} vpord ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4076:
  {evex} vpord ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4077:
  {evex} vpord ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4078:
  {evex} vpord ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4079:
  {evex} vpord ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4080:
  {evex} vpord ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4081:
  {evex} vpord ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4082:
  {evex} vpord ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4083:
  {evex} vpord zmm17{k1}, zmm18, zmm31
evex_4084:
  {evex} vpord zmm17{k1}{z}, zmm18, zmm31
evex_4085:
  {evex} vpord zmm17{k2}, zmm18, zmm31
evex_4086:
  {evex} vpord zmm17{k2}{z}, zmm18, zmm31
evex_4087:
  {evex} vpord zmm17{k3}, zmm18, zmm31
evex_4088:
  {evex} vpord zmm17{k3}{z}, zmm18, zmm31
evex_4089:
  {evex} vpord zmm17{k4}, zmm18, zmm31
evex_4090:
  {evex} vpord zmm17{k4}{z}, zmm18, zmm31
evex_4091:
  {evex} vpord zmm17{k5}, zmm18, zmm31
evex_4092:
  {evex} vpord zmm17{k5}{z}, zmm18, zmm31
evex_4093:
  {evex} vpord zmm17{k6}, zmm18, zmm31
evex_4094:
  {evex} vpord zmm17{k6}{z}, zmm18, zmm31
evex_4095:
  {evex} vpord zmm17{k7}, zmm18, zmm31
evex_4096:
  {evex} vpord zmm17{k7}{z}, zmm18, zmm31
evex_4097:
  {evex} vpord zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4098:
  {evex} vpord zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4099:
  {evex} vpord zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4100:
  {evex} vpord zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4101:
  {evex} vpord zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4102:
  {evex} vpord zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4103:
  {evex} vpord zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4104:
  {evex} vpord zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4105:
  {evex} vpord zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4106:
  {evex} vpord zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4107:
  {evex} vpord zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4108:
  {evex} vpord zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4109:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4110:
  {evex} vpord zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4111:
  {evex} vpord zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4112:
  {evex} vpord zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4113:
  {evex} vpord zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4114:
  {evex} vpord zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4115:
  {evex} vpord zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4116:
  {evex} vpord zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4117:
  {evex} vpord zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4118:
  {evex} vpord zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4119:
  {evex} vpord zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4120:
  {evex} vpord zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4121:
  {evex} vpord zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4122:
  {evex} vpord zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4123:
  {evex} vpord zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4124:
  {evex} vpord zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4125:
  {evex} vporq xmm17{k1}, xmm18, xmm31
evex_4126:
  {evex} vporq xmm17{k1}{z}, xmm18, xmm31
evex_4127:
  {evex} vporq xmm17{k2}, xmm18, xmm31
evex_4128:
  {evex} vporq xmm17{k2}{z}, xmm18, xmm31
evex_4129:
  {evex} vporq xmm17{k3}, xmm18, xmm31
evex_4130:
  {evex} vporq xmm17{k3}{z}, xmm18, xmm31
evex_4131:
  {evex} vporq xmm17{k4}, xmm18, xmm31
evex_4132:
  {evex} vporq xmm17{k4}{z}, xmm18, xmm31
evex_4133:
  {evex} vporq xmm17{k5}, xmm18, xmm31
evex_4134:
  {evex} vporq xmm17{k5}{z}, xmm18, xmm31
evex_4135:
  {evex} vporq xmm17{k6}, xmm18, xmm31
evex_4136:
  {evex} vporq xmm17{k6}{z}, xmm18, xmm31
evex_4137:
  {evex} vporq xmm17{k7}, xmm18, xmm31
evex_4138:
  {evex} vporq xmm17{k7}{z}, xmm18, xmm31
evex_4139:
  {evex} vporq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4140:
  {evex} vporq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4141:
  {evex} vporq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4142:
  {evex} vporq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4143:
  {evex} vporq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4144:
  {evex} vporq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4145:
  {evex} vporq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4146:
  {evex} vporq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4147:
  {evex} vporq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4148:
  {evex} vporq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4149:
  {evex} vporq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4150:
  {evex} vporq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4151:
  {evex} vporq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4152:
  {evex} vporq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4153:
  {evex} vporq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4154:
  {evex} vporq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4155:
  {evex} vporq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4156:
  {evex} vporq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4157:
  {evex} vporq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4158:
  {evex} vporq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4159:
  {evex} vporq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4160:
  {evex} vporq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4161:
  {evex} vporq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4162:
  {evex} vporq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4163:
  {evex} vporq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4164:
  {evex} vporq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4165:
  {evex} vporq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4166:
  {evex} vporq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4167:
  {evex} vporq ymm17{k1}, ymm18, ymm31
evex_4168:
  {evex} vporq ymm17{k1}{z}, ymm18, ymm31
evex_4169:
  {evex} vporq ymm17{k2}, ymm18, ymm31
evex_4170:
  {evex} vporq ymm17{k2}{z}, ymm18, ymm31
evex_4171:
  {evex} vporq ymm17{k3}, ymm18, ymm31
evex_4172:
  {evex} vporq ymm17{k3}{z}, ymm18, ymm31
evex_4173:
  {evex} vporq ymm17{k4}, ymm18, ymm31
evex_4174:
  {evex} vporq ymm17{k4}{z}, ymm18, ymm31
evex_4175:
  {evex} vporq ymm17{k5}, ymm18, ymm31
evex_4176:
  {evex} vporq ymm17{k5}{z}, ymm18, ymm31
evex_4177:
  {evex} vporq ymm17{k6}, ymm18, ymm31
evex_4178:
  {evex} vporq ymm17{k6}{z}, ymm18, ymm31
evex_4179:
  {evex} vporq ymm17{k7}, ymm18, ymm31
evex_4180:
  {evex} vporq ymm17{k7}{z}, ymm18, ymm31
evex_4181:
  {evex} vporq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4182:
  {evex} vporq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4183:
  {evex} vporq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4184:
  {evex} vporq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4185:
  {evex} vporq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4186:
  {evex} vporq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4187:
  {evex} vporq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4188:
  {evex} vporq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4189:
  {evex} vporq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4190:
  {evex} vporq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4191:
  {evex} vporq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4192:
  {evex} vporq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4193:
  {evex} vporq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4194:
  {evex} vporq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4195:
  {evex} vporq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4196:
  {evex} vporq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4197:
  {evex} vporq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4198:
  {evex} vporq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4199:
  {evex} vporq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4200:
  {evex} vporq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4201:
  {evex} vporq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4202:
  {evex} vporq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4203:
  {evex} vporq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4204:
  {evex} vporq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4205:
  {evex} vporq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4206:
  {evex} vporq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4207:
  {evex} vporq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4208:
  {evex} vporq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4209:
  {evex} vporq zmm17{k1}, zmm18, zmm31
evex_4210:
  {evex} vporq zmm17{k1}{z}, zmm18, zmm31
evex_4211:
  {evex} vporq zmm17{k2}, zmm18, zmm31
evex_4212:
  {evex} vporq zmm17{k2}{z}, zmm18, zmm31
evex_4213:
  {evex} vporq zmm17{k3}, zmm18, zmm31
evex_4214:
  {evex} vporq zmm17{k3}{z}, zmm18, zmm31
evex_4215:
  {evex} vporq zmm17{k4}, zmm18, zmm31
evex_4216:
  {evex} vporq zmm17{k4}{z}, zmm18, zmm31
evex_4217:
  {evex} vporq zmm17{k5}, zmm18, zmm31
evex_4218:
  {evex} vporq zmm17{k5}{z}, zmm18, zmm31
evex_4219:
  {evex} vporq zmm17{k6}, zmm18, zmm31
evex_4220:
  {evex} vporq zmm17{k6}{z}, zmm18, zmm31
evex_4221:
  {evex} vporq zmm17{k7}, zmm18, zmm31
evex_4222:
  {evex} vporq zmm17{k7}{z}, zmm18, zmm31
evex_4223:
  {evex} vporq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4224:
  {evex} vporq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4225:
  {evex} vporq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4226:
  {evex} vporq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4227:
  {evex} vporq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4228:
  {evex} vporq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4229:
  {evex} vporq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4230:
  {evex} vporq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4231:
  {evex} vporq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4232:
  {evex} vporq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4233:
  {evex} vporq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4234:
  {evex} vporq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4235:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4236:
  {evex} vporq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4237:
  {evex} vporq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4238:
  {evex} vporq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4239:
  {evex} vporq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4240:
  {evex} vporq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4241:
  {evex} vporq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4242:
  {evex} vporq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4243:
  {evex} vporq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4244:
  {evex} vporq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4245:
  {evex} vporq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4246:
  {evex} vporq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4247:
  {evex} vporq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4248:
  {evex} vporq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4249:
  {evex} vporq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4250:
  {evex} vporq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4251:
  {evex} vpminsd xmm17{k1}, xmm18, xmm31
evex_4252:
  {evex} vpminsd xmm17{k1}{z}, xmm18, xmm31
evex_4253:
  {evex} vpminsd xmm17{k2}, xmm18, xmm31
evex_4254:
  {evex} vpminsd xmm17{k2}{z}, xmm18, xmm31
evex_4255:
  {evex} vpminsd xmm17{k3}, xmm18, xmm31
evex_4256:
  {evex} vpminsd xmm17{k3}{z}, xmm18, xmm31
evex_4257:
  {evex} vpminsd xmm17{k4}, xmm18, xmm31
evex_4258:
  {evex} vpminsd xmm17{k4}{z}, xmm18, xmm31
evex_4259:
  {evex} vpminsd xmm17{k5}, xmm18, xmm31
evex_4260:
  {evex} vpminsd xmm17{k5}{z}, xmm18, xmm31
evex_4261:
  {evex} vpminsd xmm17{k6}, xmm18, xmm31
evex_4262:
  {evex} vpminsd xmm17{k6}{z}, xmm18, xmm31
evex_4263:
  {evex} vpminsd xmm17{k7}, xmm18, xmm31
evex_4264:
  {evex} vpminsd xmm17{k7}{z}, xmm18, xmm31
evex_4265:
  {evex} vpminsd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4266:
  {evex} vpminsd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4267:
  {evex} vpminsd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4268:
  {evex} vpminsd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4269:
  {evex} vpminsd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4270:
  {evex} vpminsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4271:
  {evex} vpminsd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4272:
  {evex} vpminsd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4273:
  {evex} vpminsd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4274:
  {evex} vpminsd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4275:
  {evex} vpminsd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4276:
  {evex} vpminsd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4277:
  {evex} vpminsd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4278:
  {evex} vpminsd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4279:
  {evex} vpminsd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4280:
  {evex} vpminsd xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4281:
  {evex} vpminsd xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4282:
  {evex} vpminsd xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4283:
  {evex} vpminsd xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4284:
  {evex} vpminsd xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4285:
  {evex} vpminsd xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4286:
  {evex} vpminsd xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4287:
  {evex} vpminsd xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4288:
  {evex} vpminsd xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4289:
  {evex} vpminsd xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4290:
  {evex} vpminsd xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4291:
  {evex} vpminsd xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4292:
  {evex} vpminsd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4293:
  {evex} vpminsd ymm17{k1}, ymm18, ymm31
evex_4294:
  {evex} vpminsd ymm17{k1}{z}, ymm18, ymm31
evex_4295:
  {evex} vpminsd ymm17{k2}, ymm18, ymm31
evex_4296:
  {evex} vpminsd ymm17{k2}{z}, ymm18, ymm31
evex_4297:
  {evex} vpminsd ymm17{k3}, ymm18, ymm31
evex_4298:
  {evex} vpminsd ymm17{k3}{z}, ymm18, ymm31
evex_4299:
  {evex} vpminsd ymm17{k4}, ymm18, ymm31
evex_4300:
  {evex} vpminsd ymm17{k4}{z}, ymm18, ymm31
evex_4301:
  {evex} vpminsd ymm17{k5}, ymm18, ymm31
evex_4302:
  {evex} vpminsd ymm17{k5}{z}, ymm18, ymm31
evex_4303:
  {evex} vpminsd ymm17{k6}, ymm18, ymm31
evex_4304:
  {evex} vpminsd ymm17{k6}{z}, ymm18, ymm31
evex_4305:
  {evex} vpminsd ymm17{k7}, ymm18, ymm31
evex_4306:
  {evex} vpminsd ymm17{k7}{z}, ymm18, ymm31
evex_4307:
  {evex} vpminsd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4308:
  {evex} vpminsd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4309:
  {evex} vpminsd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4310:
  {evex} vpminsd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4311:
  {evex} vpminsd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4312:
  {evex} vpminsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4313:
  {evex} vpminsd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4314:
  {evex} vpminsd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4315:
  {evex} vpminsd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4316:
  {evex} vpminsd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4317:
  {evex} vpminsd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4318:
  {evex} vpminsd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4319:
  {evex} vpminsd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4320:
  {evex} vpminsd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4321:
  {evex} vpminsd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4322:
  {evex} vpminsd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4323:
  {evex} vpminsd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4324:
  {evex} vpminsd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4325:
  {evex} vpminsd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4326:
  {evex} vpminsd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4327:
  {evex} vpminsd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4328:
  {evex} vpminsd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4329:
  {evex} vpminsd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4330:
  {evex} vpminsd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4331:
  {evex} vpminsd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4332:
  {evex} vpminsd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4333:
  {evex} vpminsd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4334:
  {evex} vpminsd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4335:
  {evex} vpminsd zmm17{k1}, zmm18, zmm31
evex_4336:
  {evex} vpminsd zmm17{k1}{z}, zmm18, zmm31
evex_4337:
  {evex} vpminsd zmm17{k2}, zmm18, zmm31
evex_4338:
  {evex} vpminsd zmm17{k2}{z}, zmm18, zmm31
evex_4339:
  {evex} vpminsd zmm17{k3}, zmm18, zmm31
evex_4340:
  {evex} vpminsd zmm17{k3}{z}, zmm18, zmm31
evex_4341:
  {evex} vpminsd zmm17{k4}, zmm18, zmm31
evex_4342:
  {evex} vpminsd zmm17{k4}{z}, zmm18, zmm31
evex_4343:
  {evex} vpminsd zmm17{k5}, zmm18, zmm31
evex_4344:
  {evex} vpminsd zmm17{k5}{z}, zmm18, zmm31
evex_4345:
  {evex} vpminsd zmm17{k6}, zmm18, zmm31
evex_4346:
  {evex} vpminsd zmm17{k6}{z}, zmm18, zmm31
evex_4347:
  {evex} vpminsd zmm17{k7}, zmm18, zmm31
evex_4348:
  {evex} vpminsd zmm17{k7}{z}, zmm18, zmm31
evex_4349:
  {evex} vpminsd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4350:
  {evex} vpminsd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4351:
  {evex} vpminsd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4352:
  {evex} vpminsd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4353:
  {evex} vpminsd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4354:
  {evex} vpminsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4355:
  {evex} vpminsd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4356:
  {evex} vpminsd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4357:
  {evex} vpminsd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4358:
  {evex} vpminsd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4359:
  {evex} vpminsd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4360:
  {evex} vpminsd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4361:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4362:
  {evex} vpminsd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4363:
  {evex} vpminsd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4364:
  {evex} vpminsd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4365:
  {evex} vpminsd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4366:
  {evex} vpminsd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4367:
  {evex} vpminsd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4368:
  {evex} vpminsd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4369:
  {evex} vpminsd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4370:
  {evex} vpminsd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4371:
  {evex} vpminsd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4372:
  {evex} vpminsd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4373:
  {evex} vpminsd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4374:
  {evex} vpminsd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4375:
  {evex} vpminsd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4376:
  {evex} vpminsd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4377:
  {evex} vpminsq xmm17{k1}, xmm18, xmm31
evex_4378:
  {evex} vpminsq xmm17{k1}{z}, xmm18, xmm31
evex_4379:
  {evex} vpminsq xmm17{k2}, xmm18, xmm31
evex_4380:
  {evex} vpminsq xmm17{k2}{z}, xmm18, xmm31
evex_4381:
  {evex} vpminsq xmm17{k3}, xmm18, xmm31
evex_4382:
  {evex} vpminsq xmm17{k3}{z}, xmm18, xmm31
evex_4383:
  {evex} vpminsq xmm17{k4}, xmm18, xmm31
evex_4384:
  {evex} vpminsq xmm17{k4}{z}, xmm18, xmm31
evex_4385:
  {evex} vpminsq xmm17{k5}, xmm18, xmm31
evex_4386:
  {evex} vpminsq xmm17{k5}{z}, xmm18, xmm31
evex_4387:
  {evex} vpminsq xmm17{k6}, xmm18, xmm31
evex_4388:
  {evex} vpminsq xmm17{k6}{z}, xmm18, xmm31
evex_4389:
  {evex} vpminsq xmm17{k7}, xmm18, xmm31
evex_4390:
  {evex} vpminsq xmm17{k7}{z}, xmm18, xmm31
evex_4391:
  {evex} vpminsq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4392:
  {evex} vpminsq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4393:
  {evex} vpminsq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4394:
  {evex} vpminsq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4395:
  {evex} vpminsq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4396:
  {evex} vpminsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4397:
  {evex} vpminsq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4398:
  {evex} vpminsq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4399:
  {evex} vpminsq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4400:
  {evex} vpminsq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4401:
  {evex} vpminsq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4402:
  {evex} vpminsq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4403:
  {evex} vpminsq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4404:
  {evex} vpminsq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4405:
  {evex} vpminsq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4406:
  {evex} vpminsq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4407:
  {evex} vpminsq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4408:
  {evex} vpminsq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4409:
  {evex} vpminsq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4410:
  {evex} vpminsq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4411:
  {evex} vpminsq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4412:
  {evex} vpminsq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4413:
  {evex} vpminsq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4414:
  {evex} vpminsq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4415:
  {evex} vpminsq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4416:
  {evex} vpminsq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4417:
  {evex} vpminsq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4418:
  {evex} vpminsq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4419:
  {evex} vpminsq ymm17{k1}, ymm18, ymm31
evex_4420:
  {evex} vpminsq ymm17{k1}{z}, ymm18, ymm31
evex_4421:
  {evex} vpminsq ymm17{k2}, ymm18, ymm31
evex_4422:
  {evex} vpminsq ymm17{k2}{z}, ymm18, ymm31
evex_4423:
  {evex} vpminsq ymm17{k3}, ymm18, ymm31
evex_4424:
  {evex} vpminsq ymm17{k3}{z}, ymm18, ymm31
evex_4425:
  {evex} vpminsq ymm17{k4}, ymm18, ymm31
evex_4426:
  {evex} vpminsq ymm17{k4}{z}, ymm18, ymm31
evex_4427:
  {evex} vpminsq ymm17{k5}, ymm18, ymm31
evex_4428:
  {evex} vpminsq ymm17{k5}{z}, ymm18, ymm31
evex_4429:
  {evex} vpminsq ymm17{k6}, ymm18, ymm31
evex_4430:
  {evex} vpminsq ymm17{k6}{z}, ymm18, ymm31
evex_4431:
  {evex} vpminsq ymm17{k7}, ymm18, ymm31
evex_4432:
  {evex} vpminsq ymm17{k7}{z}, ymm18, ymm31
evex_4433:
  {evex} vpminsq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4434:
  {evex} vpminsq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4435:
  {evex} vpminsq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4436:
  {evex} vpminsq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4437:
  {evex} vpminsq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4438:
  {evex} vpminsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4439:
  {evex} vpminsq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4440:
  {evex} vpminsq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4441:
  {evex} vpminsq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4442:
  {evex} vpminsq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4443:
  {evex} vpminsq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4444:
  {evex} vpminsq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4445:
  {evex} vpminsq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4446:
  {evex} vpminsq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4447:
  {evex} vpminsq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4448:
  {evex} vpminsq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4449:
  {evex} vpminsq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4450:
  {evex} vpminsq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4451:
  {evex} vpminsq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4452:
  {evex} vpminsq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4453:
  {evex} vpminsq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4454:
  {evex} vpminsq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4455:
  {evex} vpminsq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4456:
  {evex} vpminsq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4457:
  {evex} vpminsq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4458:
  {evex} vpminsq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4459:
  {evex} vpminsq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4460:
  {evex} vpminsq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4461:
  {evex} vpminsq zmm17{k1}, zmm18, zmm31
evex_4462:
  {evex} vpminsq zmm17{k1}{z}, zmm18, zmm31
evex_4463:
  {evex} vpminsq zmm17{k2}, zmm18, zmm31
evex_4464:
  {evex} vpminsq zmm17{k2}{z}, zmm18, zmm31
evex_4465:
  {evex} vpminsq zmm17{k3}, zmm18, zmm31
evex_4466:
  {evex} vpminsq zmm17{k3}{z}, zmm18, zmm31
evex_4467:
  {evex} vpminsq zmm17{k4}, zmm18, zmm31
evex_4468:
  {evex} vpminsq zmm17{k4}{z}, zmm18, zmm31
evex_4469:
  {evex} vpminsq zmm17{k5}, zmm18, zmm31
evex_4470:
  {evex} vpminsq zmm17{k5}{z}, zmm18, zmm31
evex_4471:
  {evex} vpminsq zmm17{k6}, zmm18, zmm31
evex_4472:
  {evex} vpminsq zmm17{k6}{z}, zmm18, zmm31
evex_4473:
  {evex} vpminsq zmm17{k7}, zmm18, zmm31
evex_4474:
  {evex} vpminsq zmm17{k7}{z}, zmm18, zmm31
evex_4475:
  {evex} vpminsq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4476:
  {evex} vpminsq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4477:
  {evex} vpminsq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4478:
  {evex} vpminsq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4479:
  {evex} vpminsq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4480:
  {evex} vpminsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4481:
  {evex} vpminsq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4482:
  {evex} vpminsq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4483:
  {evex} vpminsq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4484:
  {evex} vpminsq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4485:
  {evex} vpminsq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4486:
  {evex} vpminsq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4487:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4488:
  {evex} vpminsq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4489:
  {evex} vpminsq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4490:
  {evex} vpminsq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4491:
  {evex} vpminsq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4492:
  {evex} vpminsq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4493:
  {evex} vpminsq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4494:
  {evex} vpminsq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4495:
  {evex} vpminsq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4496:
  {evex} vpminsq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4497:
  {evex} vpminsq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4498:
  {evex} vpminsq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4499:
  {evex} vpminsq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4500:
  {evex} vpminsq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4501:
  {evex} vpminsq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4502:
  {evex} vpminsq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4503:
  {evex} vpminud xmm17{k1}, xmm18, xmm31
evex_4504:
  {evex} vpminud xmm17{k1}{z}, xmm18, xmm31
evex_4505:
  {evex} vpminud xmm17{k2}, xmm18, xmm31
evex_4506:
  {evex} vpminud xmm17{k2}{z}, xmm18, xmm31
evex_4507:
  {evex} vpminud xmm17{k3}, xmm18, xmm31
evex_4508:
  {evex} vpminud xmm17{k3}{z}, xmm18, xmm31
evex_4509:
  {evex} vpminud xmm17{k4}, xmm18, xmm31
evex_4510:
  {evex} vpminud xmm17{k4}{z}, xmm18, xmm31
evex_4511:
  {evex} vpminud xmm17{k5}, xmm18, xmm31
evex_4512:
  {evex} vpminud xmm17{k5}{z}, xmm18, xmm31
evex_4513:
  {evex} vpminud xmm17{k6}, xmm18, xmm31
evex_4514:
  {evex} vpminud xmm17{k6}{z}, xmm18, xmm31
evex_4515:
  {evex} vpminud xmm17{k7}, xmm18, xmm31
evex_4516:
  {evex} vpminud xmm17{k7}{z}, xmm18, xmm31
evex_4517:
  {evex} vpminud xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4518:
  {evex} vpminud xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4519:
  {evex} vpminud xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4520:
  {evex} vpminud xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4521:
  {evex} vpminud xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4522:
  {evex} vpminud xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4523:
  {evex} vpminud xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4524:
  {evex} vpminud xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4525:
  {evex} vpminud xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4526:
  {evex} vpminud xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4527:
  {evex} vpminud xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4528:
  {evex} vpminud xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4529:
  {evex} vpminud xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4530:
  {evex} vpminud xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4531:
  {evex} vpminud xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4532:
  {evex} vpminud xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4533:
  {evex} vpminud xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4534:
  {evex} vpminud xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4535:
  {evex} vpminud xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4536:
  {evex} vpminud xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4537:
  {evex} vpminud xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4538:
  {evex} vpminud xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4539:
  {evex} vpminud xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4540:
  {evex} vpminud xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4541:
  {evex} vpminud xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4542:
  {evex} vpminud xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4543:
  {evex} vpminud xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4544:
  {evex} vpminud xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4545:
  {evex} vpminud ymm17{k1}, ymm18, ymm31
evex_4546:
  {evex} vpminud ymm17{k1}{z}, ymm18, ymm31
evex_4547:
  {evex} vpminud ymm17{k2}, ymm18, ymm31
evex_4548:
  {evex} vpminud ymm17{k2}{z}, ymm18, ymm31
evex_4549:
  {evex} vpminud ymm17{k3}, ymm18, ymm31
evex_4550:
  {evex} vpminud ymm17{k3}{z}, ymm18, ymm31
evex_4551:
  {evex} vpminud ymm17{k4}, ymm18, ymm31
evex_4552:
  {evex} vpminud ymm17{k4}{z}, ymm18, ymm31
evex_4553:
  {evex} vpminud ymm17{k5}, ymm18, ymm31
evex_4554:
  {evex} vpminud ymm17{k5}{z}, ymm18, ymm31
evex_4555:
  {evex} vpminud ymm17{k6}, ymm18, ymm31
evex_4556:
  {evex} vpminud ymm17{k6}{z}, ymm18, ymm31
evex_4557:
  {evex} vpminud ymm17{k7}, ymm18, ymm31
evex_4558:
  {evex} vpminud ymm17{k7}{z}, ymm18, ymm31
evex_4559:
  {evex} vpminud ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4560:
  {evex} vpminud ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4561:
  {evex} vpminud ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4562:
  {evex} vpminud ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4563:
  {evex} vpminud ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4564:
  {evex} vpminud ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4565:
  {evex} vpminud ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4566:
  {evex} vpminud ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4567:
  {evex} vpminud ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4568:
  {evex} vpminud ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4569:
  {evex} vpminud ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4570:
  {evex} vpminud ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4571:
  {evex} vpminud ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4572:
  {evex} vpminud ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4573:
  {evex} vpminud ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4574:
  {evex} vpminud ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4575:
  {evex} vpminud ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4576:
  {evex} vpminud ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4577:
  {evex} vpminud ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4578:
  {evex} vpminud ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4579:
  {evex} vpminud ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4580:
  {evex} vpminud ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4581:
  {evex} vpminud ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4582:
  {evex} vpminud ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4583:
  {evex} vpminud ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4584:
  {evex} vpminud ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4585:
  {evex} vpminud ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4586:
  {evex} vpminud ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4587:
  {evex} vpminud zmm17{k1}, zmm18, zmm31
evex_4588:
  {evex} vpminud zmm17{k1}{z}, zmm18, zmm31
evex_4589:
  {evex} vpminud zmm17{k2}, zmm18, zmm31
evex_4590:
  {evex} vpminud zmm17{k2}{z}, zmm18, zmm31
evex_4591:
  {evex} vpminud zmm17{k3}, zmm18, zmm31
evex_4592:
  {evex} vpminud zmm17{k3}{z}, zmm18, zmm31
evex_4593:
  {evex} vpminud zmm17{k4}, zmm18, zmm31
evex_4594:
  {evex} vpminud zmm17{k4}{z}, zmm18, zmm31
evex_4595:
  {evex} vpminud zmm17{k5}, zmm18, zmm31
evex_4596:
  {evex} vpminud zmm17{k5}{z}, zmm18, zmm31
evex_4597:
  {evex} vpminud zmm17{k6}, zmm18, zmm31
evex_4598:
  {evex} vpminud zmm17{k6}{z}, zmm18, zmm31
evex_4599:
  {evex} vpminud zmm17{k7}, zmm18, zmm31
evex_4600:
  {evex} vpminud zmm17{k7}{z}, zmm18, zmm31
evex_4601:
  {evex} vpminud zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4602:
  {evex} vpminud zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4603:
  {evex} vpminud zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4604:
  {evex} vpminud zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4605:
  {evex} vpminud zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4606:
  {evex} vpminud zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4607:
  {evex} vpminud zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4608:
  {evex} vpminud zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4609:
  {evex} vpminud zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4610:
  {evex} vpminud zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4611:
  {evex} vpminud zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4612:
  {evex} vpminud zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4613:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4614:
  {evex} vpminud zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4615:
  {evex} vpminud zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4616:
  {evex} vpminud zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4617:
  {evex} vpminud zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4618:
  {evex} vpminud zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4619:
  {evex} vpminud zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4620:
  {evex} vpminud zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4621:
  {evex} vpminud zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4622:
  {evex} vpminud zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4623:
  {evex} vpminud zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4624:
  {evex} vpminud zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4625:
  {evex} vpminud zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4626:
  {evex} vpminud zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4627:
  {evex} vpminud zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4628:
  {evex} vpminud zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4629:
  {evex} vpminuq xmm17{k1}, xmm18, xmm31
evex_4630:
  {evex} vpminuq xmm17{k1}{z}, xmm18, xmm31
evex_4631:
  {evex} vpminuq xmm17{k2}, xmm18, xmm31
evex_4632:
  {evex} vpminuq xmm17{k2}{z}, xmm18, xmm31
evex_4633:
  {evex} vpminuq xmm17{k3}, xmm18, xmm31
evex_4634:
  {evex} vpminuq xmm17{k3}{z}, xmm18, xmm31
evex_4635:
  {evex} vpminuq xmm17{k4}, xmm18, xmm31
evex_4636:
  {evex} vpminuq xmm17{k4}{z}, xmm18, xmm31
evex_4637:
  {evex} vpminuq xmm17{k5}, xmm18, xmm31
evex_4638:
  {evex} vpminuq xmm17{k5}{z}, xmm18, xmm31
evex_4639:
  {evex} vpminuq xmm17{k6}, xmm18, xmm31
evex_4640:
  {evex} vpminuq xmm17{k6}{z}, xmm18, xmm31
evex_4641:
  {evex} vpminuq xmm17{k7}, xmm18, xmm31
evex_4642:
  {evex} vpminuq xmm17{k7}{z}, xmm18, xmm31
evex_4643:
  {evex} vpminuq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4644:
  {evex} vpminuq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4645:
  {evex} vpminuq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4646:
  {evex} vpminuq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4647:
  {evex} vpminuq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4648:
  {evex} vpminuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4649:
  {evex} vpminuq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4650:
  {evex} vpminuq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4651:
  {evex} vpminuq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4652:
  {evex} vpminuq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4653:
  {evex} vpminuq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4654:
  {evex} vpminuq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4655:
  {evex} vpminuq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4656:
  {evex} vpminuq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4657:
  {evex} vpminuq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4658:
  {evex} vpminuq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4659:
  {evex} vpminuq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4660:
  {evex} vpminuq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4661:
  {evex} vpminuq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4662:
  {evex} vpminuq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4663:
  {evex} vpminuq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4664:
  {evex} vpminuq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4665:
  {evex} vpminuq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4666:
  {evex} vpminuq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4667:
  {evex} vpminuq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4668:
  {evex} vpminuq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4669:
  {evex} vpminuq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4670:
  {evex} vpminuq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4671:
  {evex} vpminuq ymm17{k1}, ymm18, ymm31
evex_4672:
  {evex} vpminuq ymm17{k1}{z}, ymm18, ymm31
evex_4673:
  {evex} vpminuq ymm17{k2}, ymm18, ymm31
evex_4674:
  {evex} vpminuq ymm17{k2}{z}, ymm18, ymm31
evex_4675:
  {evex} vpminuq ymm17{k3}, ymm18, ymm31
evex_4676:
  {evex} vpminuq ymm17{k3}{z}, ymm18, ymm31
evex_4677:
  {evex} vpminuq ymm17{k4}, ymm18, ymm31
evex_4678:
  {evex} vpminuq ymm17{k4}{z}, ymm18, ymm31
evex_4679:
  {evex} vpminuq ymm17{k5}, ymm18, ymm31
evex_4680:
  {evex} vpminuq ymm17{k5}{z}, ymm18, ymm31
evex_4681:
  {evex} vpminuq ymm17{k6}, ymm18, ymm31
evex_4682:
  {evex} vpminuq ymm17{k6}{z}, ymm18, ymm31
evex_4683:
  {evex} vpminuq ymm17{k7}, ymm18, ymm31
evex_4684:
  {evex} vpminuq ymm17{k7}{z}, ymm18, ymm31
evex_4685:
  {evex} vpminuq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4686:
  {evex} vpminuq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4687:
  {evex} vpminuq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4688:
  {evex} vpminuq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4689:
  {evex} vpminuq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4690:
  {evex} vpminuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4691:
  {evex} vpminuq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4692:
  {evex} vpminuq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4693:
  {evex} vpminuq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4694:
  {evex} vpminuq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4695:
  {evex} vpminuq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4696:
  {evex} vpminuq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4697:
  {evex} vpminuq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4698:
  {evex} vpminuq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4699:
  {evex} vpminuq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4700:
  {evex} vpminuq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4701:
  {evex} vpminuq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4702:
  {evex} vpminuq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4703:
  {evex} vpminuq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4704:
  {evex} vpminuq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4705:
  {evex} vpminuq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4706:
  {evex} vpminuq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4707:
  {evex} vpminuq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4708:
  {evex} vpminuq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4709:
  {evex} vpminuq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4710:
  {evex} vpminuq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4711:
  {evex} vpminuq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4712:
  {evex} vpminuq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4713:
  {evex} vpminuq zmm17{k1}, zmm18, zmm31
evex_4714:
  {evex} vpminuq zmm17{k1}{z}, zmm18, zmm31
evex_4715:
  {evex} vpminuq zmm17{k2}, zmm18, zmm31
evex_4716:
  {evex} vpminuq zmm17{k2}{z}, zmm18, zmm31
evex_4717:
  {evex} vpminuq zmm17{k3}, zmm18, zmm31
evex_4718:
  {evex} vpminuq zmm17{k3}{z}, zmm18, zmm31
evex_4719:
  {evex} vpminuq zmm17{k4}, zmm18, zmm31
evex_4720:
  {evex} vpminuq zmm17{k4}{z}, zmm18, zmm31
evex_4721:
  {evex} vpminuq zmm17{k5}, zmm18, zmm31
evex_4722:
  {evex} vpminuq zmm17{k5}{z}, zmm18, zmm31
evex_4723:
  {evex} vpminuq zmm17{k6}, zmm18, zmm31
evex_4724:
  {evex} vpminuq zmm17{k6}{z}, zmm18, zmm31
evex_4725:
  {evex} vpminuq zmm17{k7}, zmm18, zmm31
evex_4726:
  {evex} vpminuq zmm17{k7}{z}, zmm18, zmm31
evex_4727:
  {evex} vpminuq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4728:
  {evex} vpminuq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4729:
  {evex} vpminuq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4730:
  {evex} vpminuq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4731:
  {evex} vpminuq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4732:
  {evex} vpminuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4733:
  {evex} vpminuq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4734:
  {evex} vpminuq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4735:
  {evex} vpminuq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4736:
  {evex} vpminuq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4737:
  {evex} vpminuq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4738:
  {evex} vpminuq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4739:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4740:
  {evex} vpminuq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4741:
  {evex} vpminuq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4742:
  {evex} vpminuq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4743:
  {evex} vpminuq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4744:
  {evex} vpminuq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4745:
  {evex} vpminuq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4746:
  {evex} vpminuq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4747:
  {evex} vpminuq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4748:
  {evex} vpminuq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4749:
  {evex} vpminuq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4750:
  {evex} vpminuq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4751:
  {evex} vpminuq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4752:
  {evex} vpminuq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4753:
  {evex} vpminuq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4754:
  {evex} vpminuq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4755:
  {evex} vpmaxsd xmm17{k1}, xmm18, xmm31
evex_4756:
  {evex} vpmaxsd xmm17{k1}{z}, xmm18, xmm31
evex_4757:
  {evex} vpmaxsd xmm17{k2}, xmm18, xmm31
evex_4758:
  {evex} vpmaxsd xmm17{k2}{z}, xmm18, xmm31
evex_4759:
  {evex} vpmaxsd xmm17{k3}, xmm18, xmm31
evex_4760:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, xmm31
evex_4761:
  {evex} vpmaxsd xmm17{k4}, xmm18, xmm31
evex_4762:
  {evex} vpmaxsd xmm17{k4}{z}, xmm18, xmm31
evex_4763:
  {evex} vpmaxsd xmm17{k5}, xmm18, xmm31
evex_4764:
  {evex} vpmaxsd xmm17{k5}{z}, xmm18, xmm31
evex_4765:
  {evex} vpmaxsd xmm17{k6}, xmm18, xmm31
evex_4766:
  {evex} vpmaxsd xmm17{k6}{z}, xmm18, xmm31
evex_4767:
  {evex} vpmaxsd xmm17{k7}, xmm18, xmm31
evex_4768:
  {evex} vpmaxsd xmm17{k7}{z}, xmm18, xmm31
evex_4769:
  {evex} vpmaxsd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4770:
  {evex} vpmaxsd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4771:
  {evex} vpmaxsd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4772:
  {evex} vpmaxsd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4773:
  {evex} vpmaxsd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4774:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4775:
  {evex} vpmaxsd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4776:
  {evex} vpmaxsd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4777:
  {evex} vpmaxsd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4778:
  {evex} vpmaxsd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4779:
  {evex} vpmaxsd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4780:
  {evex} vpmaxsd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4781:
  {evex} vpmaxsd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4782:
  {evex} vpmaxsd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4783:
  {evex} vpmaxsd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4784:
  {evex} vpmaxsd xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4785:
  {evex} vpmaxsd xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4786:
  {evex} vpmaxsd xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4787:
  {evex} vpmaxsd xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4788:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4789:
  {evex} vpmaxsd xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4790:
  {evex} vpmaxsd xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4791:
  {evex} vpmaxsd xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4792:
  {evex} vpmaxsd xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4793:
  {evex} vpmaxsd xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4794:
  {evex} vpmaxsd xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4795:
  {evex} vpmaxsd xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4796:
  {evex} vpmaxsd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_4797:
  {evex} vpmaxsd ymm17{k1}, ymm18, ymm31
evex_4798:
  {evex} vpmaxsd ymm17{k1}{z}, ymm18, ymm31
evex_4799:
  {evex} vpmaxsd ymm17{k2}, ymm18, ymm31
evex_4800:
  {evex} vpmaxsd ymm17{k2}{z}, ymm18, ymm31
evex_4801:
  {evex} vpmaxsd ymm17{k3}, ymm18, ymm31
evex_4802:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, ymm31
evex_4803:
  {evex} vpmaxsd ymm17{k4}, ymm18, ymm31
evex_4804:
  {evex} vpmaxsd ymm17{k4}{z}, ymm18, ymm31
evex_4805:
  {evex} vpmaxsd ymm17{k5}, ymm18, ymm31
evex_4806:
  {evex} vpmaxsd ymm17{k5}{z}, ymm18, ymm31
evex_4807:
  {evex} vpmaxsd ymm17{k6}, ymm18, ymm31
evex_4808:
  {evex} vpmaxsd ymm17{k6}{z}, ymm18, ymm31
evex_4809:
  {evex} vpmaxsd ymm17{k7}, ymm18, ymm31
evex_4810:
  {evex} vpmaxsd ymm17{k7}{z}, ymm18, ymm31
evex_4811:
  {evex} vpmaxsd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4812:
  {evex} vpmaxsd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4813:
  {evex} vpmaxsd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4814:
  {evex} vpmaxsd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4815:
  {evex} vpmaxsd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4816:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4817:
  {evex} vpmaxsd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4818:
  {evex} vpmaxsd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4819:
  {evex} vpmaxsd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4820:
  {evex} vpmaxsd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4821:
  {evex} vpmaxsd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4822:
  {evex} vpmaxsd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4823:
  {evex} vpmaxsd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4824:
  {evex} vpmaxsd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4825:
  {evex} vpmaxsd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4826:
  {evex} vpmaxsd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4827:
  {evex} vpmaxsd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4828:
  {evex} vpmaxsd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4829:
  {evex} vpmaxsd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4830:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4831:
  {evex} vpmaxsd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4832:
  {evex} vpmaxsd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4833:
  {evex} vpmaxsd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4834:
  {evex} vpmaxsd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4835:
  {evex} vpmaxsd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4836:
  {evex} vpmaxsd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4837:
  {evex} vpmaxsd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4838:
  {evex} vpmaxsd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_4839:
  {evex} vpmaxsd zmm17{k1}, zmm18, zmm31
evex_4840:
  {evex} vpmaxsd zmm17{k1}{z}, zmm18, zmm31
evex_4841:
  {evex} vpmaxsd zmm17{k2}, zmm18, zmm31
evex_4842:
  {evex} vpmaxsd zmm17{k2}{z}, zmm18, zmm31
evex_4843:
  {evex} vpmaxsd zmm17{k3}, zmm18, zmm31
evex_4844:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, zmm31
evex_4845:
  {evex} vpmaxsd zmm17{k4}, zmm18, zmm31
evex_4846:
  {evex} vpmaxsd zmm17{k4}{z}, zmm18, zmm31
evex_4847:
  {evex} vpmaxsd zmm17{k5}, zmm18, zmm31
evex_4848:
  {evex} vpmaxsd zmm17{k5}{z}, zmm18, zmm31
evex_4849:
  {evex} vpmaxsd zmm17{k6}, zmm18, zmm31
evex_4850:
  {evex} vpmaxsd zmm17{k6}{z}, zmm18, zmm31
evex_4851:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmm31
evex_4852:
  {evex} vpmaxsd zmm17{k7}{z}, zmm18, zmm31
evex_4853:
  {evex} vpmaxsd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4854:
  {evex} vpmaxsd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4855:
  {evex} vpmaxsd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4856:
  {evex} vpmaxsd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4857:
  {evex} vpmaxsd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4858:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4859:
  {evex} vpmaxsd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4860:
  {evex} vpmaxsd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4861:
  {evex} vpmaxsd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4862:
  {evex} vpmaxsd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4863:
  {evex} vpmaxsd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4864:
  {evex} vpmaxsd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4865:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4866:
  {evex} vpmaxsd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4867:
  {evex} vpmaxsd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4868:
  {evex} vpmaxsd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4869:
  {evex} vpmaxsd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4870:
  {evex} vpmaxsd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4871:
  {evex} vpmaxsd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4872:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4873:
  {evex} vpmaxsd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4874:
  {evex} vpmaxsd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4875:
  {evex} vpmaxsd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4876:
  {evex} vpmaxsd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4877:
  {evex} vpmaxsd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4878:
  {evex} vpmaxsd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4879:
  {evex} vpmaxsd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4880:
  {evex} vpmaxsd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_4881:
  {evex} vpmaxsq xmm17{k1}, xmm18, xmm31
evex_4882:
  {evex} vpmaxsq xmm17{k1}{z}, xmm18, xmm31
evex_4883:
  {evex} vpmaxsq xmm17{k2}, xmm18, xmm31
evex_4884:
  {evex} vpmaxsq xmm17{k2}{z}, xmm18, xmm31
evex_4885:
  {evex} vpmaxsq xmm17{k3}, xmm18, xmm31
evex_4886:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, xmm31
evex_4887:
  {evex} vpmaxsq xmm17{k4}, xmm18, xmm31
evex_4888:
  {evex} vpmaxsq xmm17{k4}{z}, xmm18, xmm31
evex_4889:
  {evex} vpmaxsq xmm17{k5}, xmm18, xmm31
evex_4890:
  {evex} vpmaxsq xmm17{k5}{z}, xmm18, xmm31
evex_4891:
  {evex} vpmaxsq xmm17{k6}, xmm18, xmm31
evex_4892:
  {evex} vpmaxsq xmm17{k6}{z}, xmm18, xmm31
evex_4893:
  {evex} vpmaxsq xmm17{k7}, xmm18, xmm31
evex_4894:
  {evex} vpmaxsq xmm17{k7}{z}, xmm18, xmm31
evex_4895:
  {evex} vpmaxsq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4896:
  {evex} vpmaxsq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4897:
  {evex} vpmaxsq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4898:
  {evex} vpmaxsq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4899:
  {evex} vpmaxsq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4900:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4901:
  {evex} vpmaxsq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4902:
  {evex} vpmaxsq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4903:
  {evex} vpmaxsq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4904:
  {evex} vpmaxsq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4905:
  {evex} vpmaxsq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4906:
  {evex} vpmaxsq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4907:
  {evex} vpmaxsq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4908:
  {evex} vpmaxsq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_4909:
  {evex} vpmaxsq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4910:
  {evex} vpmaxsq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4911:
  {evex} vpmaxsq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4912:
  {evex} vpmaxsq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4913:
  {evex} vpmaxsq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4914:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4915:
  {evex} vpmaxsq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4916:
  {evex} vpmaxsq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4917:
  {evex} vpmaxsq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4918:
  {evex} vpmaxsq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4919:
  {evex} vpmaxsq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4920:
  {evex} vpmaxsq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4921:
  {evex} vpmaxsq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4922:
  {evex} vpmaxsq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_4923:
  {evex} vpmaxsq ymm17{k1}, ymm18, ymm31
evex_4924:
  {evex} vpmaxsq ymm17{k1}{z}, ymm18, ymm31
evex_4925:
  {evex} vpmaxsq ymm17{k2}, ymm18, ymm31
evex_4926:
  {evex} vpmaxsq ymm17{k2}{z}, ymm18, ymm31
evex_4927:
  {evex} vpmaxsq ymm17{k3}, ymm18, ymm31
evex_4928:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, ymm31
evex_4929:
  {evex} vpmaxsq ymm17{k4}, ymm18, ymm31
evex_4930:
  {evex} vpmaxsq ymm17{k4}{z}, ymm18, ymm31
evex_4931:
  {evex} vpmaxsq ymm17{k5}, ymm18, ymm31
evex_4932:
  {evex} vpmaxsq ymm17{k5}{z}, ymm18, ymm31
evex_4933:
  {evex} vpmaxsq ymm17{k6}, ymm18, ymm31
evex_4934:
  {evex} vpmaxsq ymm17{k6}{z}, ymm18, ymm31
evex_4935:
  {evex} vpmaxsq ymm17{k7}, ymm18, ymm31
evex_4936:
  {evex} vpmaxsq ymm17{k7}{z}, ymm18, ymm31
evex_4937:
  {evex} vpmaxsq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4938:
  {evex} vpmaxsq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4939:
  {evex} vpmaxsq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4940:
  {evex} vpmaxsq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4941:
  {evex} vpmaxsq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4942:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4943:
  {evex} vpmaxsq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4944:
  {evex} vpmaxsq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4945:
  {evex} vpmaxsq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4946:
  {evex} vpmaxsq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4947:
  {evex} vpmaxsq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4948:
  {evex} vpmaxsq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4949:
  {evex} vpmaxsq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4950:
  {evex} vpmaxsq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_4951:
  {evex} vpmaxsq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4952:
  {evex} vpmaxsq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4953:
  {evex} vpmaxsq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4954:
  {evex} vpmaxsq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4955:
  {evex} vpmaxsq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4956:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4957:
  {evex} vpmaxsq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4958:
  {evex} vpmaxsq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4959:
  {evex} vpmaxsq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4960:
  {evex} vpmaxsq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4961:
  {evex} vpmaxsq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4962:
  {evex} vpmaxsq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4963:
  {evex} vpmaxsq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4964:
  {evex} vpmaxsq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_4965:
  {evex} vpmaxsq zmm17{k1}, zmm18, zmm31
evex_4966:
  {evex} vpmaxsq zmm17{k1}{z}, zmm18, zmm31
evex_4967:
  {evex} vpmaxsq zmm17{k2}, zmm18, zmm31
evex_4968:
  {evex} vpmaxsq zmm17{k2}{z}, zmm18, zmm31
evex_4969:
  {evex} vpmaxsq zmm17{k3}, zmm18, zmm31
evex_4970:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, zmm31
evex_4971:
  {evex} vpmaxsq zmm17{k4}, zmm18, zmm31
evex_4972:
  {evex} vpmaxsq zmm17{k4}{z}, zmm18, zmm31
evex_4973:
  {evex} vpmaxsq zmm17{k5}, zmm18, zmm31
evex_4974:
  {evex} vpmaxsq zmm17{k5}{z}, zmm18, zmm31
evex_4975:
  {evex} vpmaxsq zmm17{k6}, zmm18, zmm31
evex_4976:
  {evex} vpmaxsq zmm17{k6}{z}, zmm18, zmm31
evex_4977:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmm31
evex_4978:
  {evex} vpmaxsq zmm17{k7}{z}, zmm18, zmm31
evex_4979:
  {evex} vpmaxsq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4980:
  {evex} vpmaxsq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4981:
  {evex} vpmaxsq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4982:
  {evex} vpmaxsq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4983:
  {evex} vpmaxsq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4984:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4985:
  {evex} vpmaxsq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4986:
  {evex} vpmaxsq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4987:
  {evex} vpmaxsq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4988:
  {evex} vpmaxsq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4989:
  {evex} vpmaxsq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4990:
  {evex} vpmaxsq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4991:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4992:
  {evex} vpmaxsq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_4993:
  {evex} vpmaxsq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4994:
  {evex} vpmaxsq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4995:
  {evex} vpmaxsq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4996:
  {evex} vpmaxsq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4997:
  {evex} vpmaxsq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4998:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_4999:
  {evex} vpmaxsq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5000:
  {evex} vpmaxsq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5001:
  {evex} vpmaxsq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5002:
  {evex} vpmaxsq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5003:
  {evex} vpmaxsq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5004:
  {evex} vpmaxsq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5005:
  {evex} vpmaxsq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5006:
  {evex} vpmaxsq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5007:
  {evex} vpmaxud xmm17{k1}, xmm18, xmm31
evex_5008:
  {evex} vpmaxud xmm17{k1}{z}, xmm18, xmm31
evex_5009:
  {evex} vpmaxud xmm17{k2}, xmm18, xmm31
evex_5010:
  {evex} vpmaxud xmm17{k2}{z}, xmm18, xmm31
evex_5011:
  {evex} vpmaxud xmm17{k3}, xmm18, xmm31
evex_5012:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, xmm31
evex_5013:
  {evex} vpmaxud xmm17{k4}, xmm18, xmm31
evex_5014:
  {evex} vpmaxud xmm17{k4}{z}, xmm18, xmm31
evex_5015:
  {evex} vpmaxud xmm17{k5}, xmm18, xmm31
evex_5016:
  {evex} vpmaxud xmm17{k5}{z}, xmm18, xmm31
evex_5017:
  {evex} vpmaxud xmm17{k6}, xmm18, xmm31
evex_5018:
  {evex} vpmaxud xmm17{k6}{z}, xmm18, xmm31
evex_5019:
  {evex} vpmaxud xmm17{k7}, xmm18, xmm31
evex_5020:
  {evex} vpmaxud xmm17{k7}{z}, xmm18, xmm31
evex_5021:
  {evex} vpmaxud xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5022:
  {evex} vpmaxud xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5023:
  {evex} vpmaxud xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5024:
  {evex} vpmaxud xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5025:
  {evex} vpmaxud xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5026:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5027:
  {evex} vpmaxud xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5028:
  {evex} vpmaxud xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5029:
  {evex} vpmaxud xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5030:
  {evex} vpmaxud xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5031:
  {evex} vpmaxud xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5032:
  {evex} vpmaxud xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5033:
  {evex} vpmaxud xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5034:
  {evex} vpmaxud xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5035:
  {evex} vpmaxud xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5036:
  {evex} vpmaxud xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5037:
  {evex} vpmaxud xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5038:
  {evex} vpmaxud xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5039:
  {evex} vpmaxud xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5040:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5041:
  {evex} vpmaxud xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5042:
  {evex} vpmaxud xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5043:
  {evex} vpmaxud xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5044:
  {evex} vpmaxud xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5045:
  {evex} vpmaxud xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5046:
  {evex} vpmaxud xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5047:
  {evex} vpmaxud xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5048:
  {evex} vpmaxud xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5049:
  {evex} vpmaxud ymm17{k1}, ymm18, ymm31
evex_5050:
  {evex} vpmaxud ymm17{k1}{z}, ymm18, ymm31
evex_5051:
  {evex} vpmaxud ymm17{k2}, ymm18, ymm31
evex_5052:
  {evex} vpmaxud ymm17{k2}{z}, ymm18, ymm31
evex_5053:
  {evex} vpmaxud ymm17{k3}, ymm18, ymm31
evex_5054:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, ymm31
evex_5055:
  {evex} vpmaxud ymm17{k4}, ymm18, ymm31
evex_5056:
  {evex} vpmaxud ymm17{k4}{z}, ymm18, ymm31
evex_5057:
  {evex} vpmaxud ymm17{k5}, ymm18, ymm31
evex_5058:
  {evex} vpmaxud ymm17{k5}{z}, ymm18, ymm31
evex_5059:
  {evex} vpmaxud ymm17{k6}, ymm18, ymm31
evex_5060:
  {evex} vpmaxud ymm17{k6}{z}, ymm18, ymm31
evex_5061:
  {evex} vpmaxud ymm17{k7}, ymm18, ymm31
evex_5062:
  {evex} vpmaxud ymm17{k7}{z}, ymm18, ymm31
evex_5063:
  {evex} vpmaxud ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5064:
  {evex} vpmaxud ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5065:
  {evex} vpmaxud ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5066:
  {evex} vpmaxud ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5067:
  {evex} vpmaxud ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5068:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5069:
  {evex} vpmaxud ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5070:
  {evex} vpmaxud ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5071:
  {evex} vpmaxud ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5072:
  {evex} vpmaxud ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5073:
  {evex} vpmaxud ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5074:
  {evex} vpmaxud ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5075:
  {evex} vpmaxud ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5076:
  {evex} vpmaxud ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5077:
  {evex} vpmaxud ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5078:
  {evex} vpmaxud ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5079:
  {evex} vpmaxud ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5080:
  {evex} vpmaxud ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5081:
  {evex} vpmaxud ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5082:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5083:
  {evex} vpmaxud ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5084:
  {evex} vpmaxud ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5085:
  {evex} vpmaxud ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5086:
  {evex} vpmaxud ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5087:
  {evex} vpmaxud ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5088:
  {evex} vpmaxud ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5089:
  {evex} vpmaxud ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5090:
  {evex} vpmaxud ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5091:
  {evex} vpmaxud zmm17{k1}, zmm18, zmm31
evex_5092:
  {evex} vpmaxud zmm17{k1}{z}, zmm18, zmm31
evex_5093:
  {evex} vpmaxud zmm17{k2}, zmm18, zmm31
evex_5094:
  {evex} vpmaxud zmm17{k2}{z}, zmm18, zmm31
evex_5095:
  {evex} vpmaxud zmm17{k3}, zmm18, zmm31
evex_5096:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, zmm31
evex_5097:
  {evex} vpmaxud zmm17{k4}, zmm18, zmm31
evex_5098:
  {evex} vpmaxud zmm17{k4}{z}, zmm18, zmm31
evex_5099:
  {evex} vpmaxud zmm17{k5}, zmm18, zmm31
evex_5100:
  {evex} vpmaxud zmm17{k5}{z}, zmm18, zmm31
evex_5101:
  {evex} vpmaxud zmm17{k6}, zmm18, zmm31
evex_5102:
  {evex} vpmaxud zmm17{k6}{z}, zmm18, zmm31
evex_5103:
  {evex} vpmaxud zmm17{k7}, zmm18, zmm31
evex_5104:
  {evex} vpmaxud zmm17{k7}{z}, zmm18, zmm31
evex_5105:
  {evex} vpmaxud zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5106:
  {evex} vpmaxud zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5107:
  {evex} vpmaxud zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5108:
  {evex} vpmaxud zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5109:
  {evex} vpmaxud zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5110:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5111:
  {evex} vpmaxud zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5112:
  {evex} vpmaxud zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5113:
  {evex} vpmaxud zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5114:
  {evex} vpmaxud zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5115:
  {evex} vpmaxud zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5116:
  {evex} vpmaxud zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5117:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5118:
  {evex} vpmaxud zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5119:
  {evex} vpmaxud zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5120:
  {evex} vpmaxud zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5121:
  {evex} vpmaxud zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5122:
  {evex} vpmaxud zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5123:
  {evex} vpmaxud zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5124:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5125:
  {evex} vpmaxud zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5126:
  {evex} vpmaxud zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5127:
  {evex} vpmaxud zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5128:
  {evex} vpmaxud zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5129:
  {evex} vpmaxud zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5130:
  {evex} vpmaxud zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5131:
  {evex} vpmaxud zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5132:
  {evex} vpmaxud zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5133:
  {evex} vpmaxuq xmm17{k1}, xmm18, xmm31
evex_5134:
  {evex} vpmaxuq xmm17{k1}{z}, xmm18, xmm31
evex_5135:
  {evex} vpmaxuq xmm17{k2}, xmm18, xmm31
evex_5136:
  {evex} vpmaxuq xmm17{k2}{z}, xmm18, xmm31
evex_5137:
  {evex} vpmaxuq xmm17{k3}, xmm18, xmm31
evex_5138:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, xmm31
evex_5139:
  {evex} vpmaxuq xmm17{k4}, xmm18, xmm31
evex_5140:
  {evex} vpmaxuq xmm17{k4}{z}, xmm18, xmm31
evex_5141:
  {evex} vpmaxuq xmm17{k5}, xmm18, xmm31
evex_5142:
  {evex} vpmaxuq xmm17{k5}{z}, xmm18, xmm31
evex_5143:
  {evex} vpmaxuq xmm17{k6}, xmm18, xmm31
evex_5144:
  {evex} vpmaxuq xmm17{k6}{z}, xmm18, xmm31
evex_5145:
  {evex} vpmaxuq xmm17{k7}, xmm18, xmm31
evex_5146:
  {evex} vpmaxuq xmm17{k7}{z}, xmm18, xmm31
evex_5147:
  {evex} vpmaxuq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5148:
  {evex} vpmaxuq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5149:
  {evex} vpmaxuq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5150:
  {evex} vpmaxuq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5151:
  {evex} vpmaxuq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5152:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5153:
  {evex} vpmaxuq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5154:
  {evex} vpmaxuq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5155:
  {evex} vpmaxuq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5156:
  {evex} vpmaxuq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5157:
  {evex} vpmaxuq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5158:
  {evex} vpmaxuq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5159:
  {evex} vpmaxuq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5160:
  {evex} vpmaxuq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5161:
  {evex} vpmaxuq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5162:
  {evex} vpmaxuq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5163:
  {evex} vpmaxuq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5164:
  {evex} vpmaxuq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5165:
  {evex} vpmaxuq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5166:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5167:
  {evex} vpmaxuq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5168:
  {evex} vpmaxuq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5169:
  {evex} vpmaxuq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5170:
  {evex} vpmaxuq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5171:
  {evex} vpmaxuq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5172:
  {evex} vpmaxuq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5173:
  {evex} vpmaxuq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5174:
  {evex} vpmaxuq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5175:
  {evex} vpmaxuq ymm17{k1}, ymm18, ymm31
evex_5176:
  {evex} vpmaxuq ymm17{k1}{z}, ymm18, ymm31
evex_5177:
  {evex} vpmaxuq ymm17{k2}, ymm18, ymm31
evex_5178:
  {evex} vpmaxuq ymm17{k2}{z}, ymm18, ymm31
evex_5179:
  {evex} vpmaxuq ymm17{k3}, ymm18, ymm31
evex_5180:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, ymm31
evex_5181:
  {evex} vpmaxuq ymm17{k4}, ymm18, ymm31
evex_5182:
  {evex} vpmaxuq ymm17{k4}{z}, ymm18, ymm31
evex_5183:
  {evex} vpmaxuq ymm17{k5}, ymm18, ymm31
evex_5184:
  {evex} vpmaxuq ymm17{k5}{z}, ymm18, ymm31
evex_5185:
  {evex} vpmaxuq ymm17{k6}, ymm18, ymm31
evex_5186:
  {evex} vpmaxuq ymm17{k6}{z}, ymm18, ymm31
evex_5187:
  {evex} vpmaxuq ymm17{k7}, ymm18, ymm31
evex_5188:
  {evex} vpmaxuq ymm17{k7}{z}, ymm18, ymm31
evex_5189:
  {evex} vpmaxuq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5190:
  {evex} vpmaxuq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5191:
  {evex} vpmaxuq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5192:
  {evex} vpmaxuq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5193:
  {evex} vpmaxuq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5194:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5195:
  {evex} vpmaxuq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5196:
  {evex} vpmaxuq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5197:
  {evex} vpmaxuq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5198:
  {evex} vpmaxuq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5199:
  {evex} vpmaxuq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5200:
  {evex} vpmaxuq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5201:
  {evex} vpmaxuq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5202:
  {evex} vpmaxuq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5203:
  {evex} vpmaxuq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5204:
  {evex} vpmaxuq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5205:
  {evex} vpmaxuq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5206:
  {evex} vpmaxuq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5207:
  {evex} vpmaxuq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5208:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5209:
  {evex} vpmaxuq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5210:
  {evex} vpmaxuq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5211:
  {evex} vpmaxuq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5212:
  {evex} vpmaxuq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5213:
  {evex} vpmaxuq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5214:
  {evex} vpmaxuq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5215:
  {evex} vpmaxuq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5216:
  {evex} vpmaxuq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5217:
  {evex} vpmaxuq zmm17{k1}, zmm18, zmm31
evex_5218:
  {evex} vpmaxuq zmm17{k1}{z}, zmm18, zmm31
evex_5219:
  {evex} vpmaxuq zmm17{k2}, zmm18, zmm31
evex_5220:
  {evex} vpmaxuq zmm17{k2}{z}, zmm18, zmm31
evex_5221:
  {evex} vpmaxuq zmm17{k3}, zmm18, zmm31
evex_5222:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, zmm31
evex_5223:
  {evex} vpmaxuq zmm17{k4}, zmm18, zmm31
evex_5224:
  {evex} vpmaxuq zmm17{k4}{z}, zmm18, zmm31
evex_5225:
  {evex} vpmaxuq zmm17{k5}, zmm18, zmm31
evex_5226:
  {evex} vpmaxuq zmm17{k5}{z}, zmm18, zmm31
evex_5227:
  {evex} vpmaxuq zmm17{k6}, zmm18, zmm31
evex_5228:
  {evex} vpmaxuq zmm17{k6}{z}, zmm18, zmm31
evex_5229:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmm31
evex_5230:
  {evex} vpmaxuq zmm17{k7}{z}, zmm18, zmm31
evex_5231:
  {evex} vpmaxuq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5232:
  {evex} vpmaxuq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5233:
  {evex} vpmaxuq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5234:
  {evex} vpmaxuq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5235:
  {evex} vpmaxuq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5236:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5237:
  {evex} vpmaxuq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5238:
  {evex} vpmaxuq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5239:
  {evex} vpmaxuq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5240:
  {evex} vpmaxuq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5241:
  {evex} vpmaxuq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5242:
  {evex} vpmaxuq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5243:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5244:
  {evex} vpmaxuq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5245:
  {evex} vpmaxuq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5246:
  {evex} vpmaxuq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5247:
  {evex} vpmaxuq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5248:
  {evex} vpmaxuq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5249:
  {evex} vpmaxuq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5250:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5251:
  {evex} vpmaxuq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5252:
  {evex} vpmaxuq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5253:
  {evex} vpmaxuq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5254:
  {evex} vpmaxuq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5255:
  {evex} vpmaxuq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5256:
  {evex} vpmaxuq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5257:
  {evex} vpmaxuq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5258:
  {evex} vpmaxuq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5259:
  {evex} vpsllvd xmm17{k1}, xmm18, xmm31
evex_5260:
  {evex} vpsllvd xmm17{k1}{z}, xmm18, xmm31
evex_5261:
  {evex} vpsllvd xmm17{k2}, xmm18, xmm31
evex_5262:
  {evex} vpsllvd xmm17{k2}{z}, xmm18, xmm31
evex_5263:
  {evex} vpsllvd xmm17{k3}, xmm18, xmm31
evex_5264:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, xmm31
evex_5265:
  {evex} vpsllvd xmm17{k4}, xmm18, xmm31
evex_5266:
  {evex} vpsllvd xmm17{k4}{z}, xmm18, xmm31
evex_5267:
  {evex} vpsllvd xmm17{k5}, xmm18, xmm31
evex_5268:
  {evex} vpsllvd xmm17{k5}{z}, xmm18, xmm31
evex_5269:
  {evex} vpsllvd xmm17{k6}, xmm18, xmm31
evex_5270:
  {evex} vpsllvd xmm17{k6}{z}, xmm18, xmm31
evex_5271:
  {evex} vpsllvd xmm17{k7}, xmm18, xmm31
evex_5272:
  {evex} vpsllvd xmm17{k7}{z}, xmm18, xmm31
evex_5273:
  {evex} vpsllvd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5274:
  {evex} vpsllvd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5275:
  {evex} vpsllvd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5276:
  {evex} vpsllvd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5277:
  {evex} vpsllvd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5278:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5279:
  {evex} vpsllvd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5280:
  {evex} vpsllvd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5281:
  {evex} vpsllvd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5282:
  {evex} vpsllvd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5283:
  {evex} vpsllvd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5284:
  {evex} vpsllvd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5285:
  {evex} vpsllvd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5286:
  {evex} vpsllvd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5287:
  {evex} vpsllvd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5288:
  {evex} vpsllvd xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5289:
  {evex} vpsllvd xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5290:
  {evex} vpsllvd xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5291:
  {evex} vpsllvd xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5292:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5293:
  {evex} vpsllvd xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5294:
  {evex} vpsllvd xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5295:
  {evex} vpsllvd xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5296:
  {evex} vpsllvd xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5297:
  {evex} vpsllvd xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5298:
  {evex} vpsllvd xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5299:
  {evex} vpsllvd xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5300:
  {evex} vpsllvd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5301:
  {evex} vpsllvd ymm17{k1}, ymm18, ymm31
evex_5302:
  {evex} vpsllvd ymm17{k1}{z}, ymm18, ymm31
evex_5303:
  {evex} vpsllvd ymm17{k2}, ymm18, ymm31
evex_5304:
  {evex} vpsllvd ymm17{k2}{z}, ymm18, ymm31
evex_5305:
  {evex} vpsllvd ymm17{k3}, ymm18, ymm31
evex_5306:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, ymm31
evex_5307:
  {evex} vpsllvd ymm17{k4}, ymm18, ymm31
evex_5308:
  {evex} vpsllvd ymm17{k4}{z}, ymm18, ymm31
evex_5309:
  {evex} vpsllvd ymm17{k5}, ymm18, ymm31
evex_5310:
  {evex} vpsllvd ymm17{k5}{z}, ymm18, ymm31
evex_5311:
  {evex} vpsllvd ymm17{k6}, ymm18, ymm31
evex_5312:
  {evex} vpsllvd ymm17{k6}{z}, ymm18, ymm31
evex_5313:
  {evex} vpsllvd ymm17{k7}, ymm18, ymm31
evex_5314:
  {evex} vpsllvd ymm17{k7}{z}, ymm18, ymm31
evex_5315:
  {evex} vpsllvd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5316:
  {evex} vpsllvd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5317:
  {evex} vpsllvd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5318:
  {evex} vpsllvd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5319:
  {evex} vpsllvd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5320:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5321:
  {evex} vpsllvd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5322:
  {evex} vpsllvd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5323:
  {evex} vpsllvd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5324:
  {evex} vpsllvd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5325:
  {evex} vpsllvd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5326:
  {evex} vpsllvd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5327:
  {evex} vpsllvd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5328:
  {evex} vpsllvd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5329:
  {evex} vpsllvd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5330:
  {evex} vpsllvd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5331:
  {evex} vpsllvd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5332:
  {evex} vpsllvd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5333:
  {evex} vpsllvd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5334:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5335:
  {evex} vpsllvd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5336:
  {evex} vpsllvd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5337:
  {evex} vpsllvd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5338:
  {evex} vpsllvd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5339:
  {evex} vpsllvd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5340:
  {evex} vpsllvd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5341:
  {evex} vpsllvd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5342:
  {evex} vpsllvd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5343:
  {evex} vpsllvd zmm17{k1}, zmm18, zmm31
evex_5344:
  {evex} vpsllvd zmm17{k1}{z}, zmm18, zmm31
evex_5345:
  {evex} vpsllvd zmm17{k2}, zmm18, zmm31
evex_5346:
  {evex} vpsllvd zmm17{k2}{z}, zmm18, zmm31
evex_5347:
  {evex} vpsllvd zmm17{k3}, zmm18, zmm31
evex_5348:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, zmm31
evex_5349:
  {evex} vpsllvd zmm17{k4}, zmm18, zmm31
evex_5350:
  {evex} vpsllvd zmm17{k4}{z}, zmm18, zmm31
evex_5351:
  {evex} vpsllvd zmm17{k5}, zmm18, zmm31
evex_5352:
  {evex} vpsllvd zmm17{k5}{z}, zmm18, zmm31
evex_5353:
  {evex} vpsllvd zmm17{k6}, zmm18, zmm31
evex_5354:
  {evex} vpsllvd zmm17{k6}{z}, zmm18, zmm31
evex_5355:
  {evex} vpsllvd zmm17{k7}, zmm18, zmm31
evex_5356:
  {evex} vpsllvd zmm17{k7}{z}, zmm18, zmm31
evex_5357:
  {evex} vpsllvd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5358:
  {evex} vpsllvd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5359:
  {evex} vpsllvd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5360:
  {evex} vpsllvd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5361:
  {evex} vpsllvd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5362:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5363:
  {evex} vpsllvd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5364:
  {evex} vpsllvd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5365:
  {evex} vpsllvd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5366:
  {evex} vpsllvd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5367:
  {evex} vpsllvd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5368:
  {evex} vpsllvd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5369:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5370:
  {evex} vpsllvd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5371:
  {evex} vpsllvd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5372:
  {evex} vpsllvd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5373:
  {evex} vpsllvd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5374:
  {evex} vpsllvd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5375:
  {evex} vpsllvd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5376:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5377:
  {evex} vpsllvd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5378:
  {evex} vpsllvd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5379:
  {evex} vpsllvd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5380:
  {evex} vpsllvd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5381:
  {evex} vpsllvd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5382:
  {evex} vpsllvd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5383:
  {evex} vpsllvd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5384:
  {evex} vpsllvd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5385:
  {evex} vpsllvq xmm17{k1}, xmm18, xmm31
evex_5386:
  {evex} vpsllvq xmm17{k1}{z}, xmm18, xmm31
evex_5387:
  {evex} vpsllvq xmm17{k2}, xmm18, xmm31
evex_5388:
  {evex} vpsllvq xmm17{k2}{z}, xmm18, xmm31
evex_5389:
  {evex} vpsllvq xmm17{k3}, xmm18, xmm31
evex_5390:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, xmm31
evex_5391:
  {evex} vpsllvq xmm17{k4}, xmm18, xmm31
evex_5392:
  {evex} vpsllvq xmm17{k4}{z}, xmm18, xmm31
evex_5393:
  {evex} vpsllvq xmm17{k5}, xmm18, xmm31
evex_5394:
  {evex} vpsllvq xmm17{k5}{z}, xmm18, xmm31
evex_5395:
  {evex} vpsllvq xmm17{k6}, xmm18, xmm31
evex_5396:
  {evex} vpsllvq xmm17{k6}{z}, xmm18, xmm31
evex_5397:
  {evex} vpsllvq xmm17{k7}, xmm18, xmm31
evex_5398:
  {evex} vpsllvq xmm17{k7}{z}, xmm18, xmm31
evex_5399:
  {evex} vpsllvq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5400:
  {evex} vpsllvq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5401:
  {evex} vpsllvq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5402:
  {evex} vpsllvq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5403:
  {evex} vpsllvq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5404:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5405:
  {evex} vpsllvq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5406:
  {evex} vpsllvq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5407:
  {evex} vpsllvq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5408:
  {evex} vpsllvq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5409:
  {evex} vpsllvq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5410:
  {evex} vpsllvq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5411:
  {evex} vpsllvq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5412:
  {evex} vpsllvq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5413:
  {evex} vpsllvq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5414:
  {evex} vpsllvq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5415:
  {evex} vpsllvq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5416:
  {evex} vpsllvq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5417:
  {evex} vpsllvq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5418:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5419:
  {evex} vpsllvq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5420:
  {evex} vpsllvq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5421:
  {evex} vpsllvq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5422:
  {evex} vpsllvq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5423:
  {evex} vpsllvq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5424:
  {evex} vpsllvq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5425:
  {evex} vpsllvq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5426:
  {evex} vpsllvq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5427:
  {evex} vpsllvq ymm17{k1}, ymm18, ymm31
evex_5428:
  {evex} vpsllvq ymm17{k1}{z}, ymm18, ymm31
evex_5429:
  {evex} vpsllvq ymm17{k2}, ymm18, ymm31
evex_5430:
  {evex} vpsllvq ymm17{k2}{z}, ymm18, ymm31
evex_5431:
  {evex} vpsllvq ymm17{k3}, ymm18, ymm31
evex_5432:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, ymm31
evex_5433:
  {evex} vpsllvq ymm17{k4}, ymm18, ymm31
evex_5434:
  {evex} vpsllvq ymm17{k4}{z}, ymm18, ymm31
evex_5435:
  {evex} vpsllvq ymm17{k5}, ymm18, ymm31
evex_5436:
  {evex} vpsllvq ymm17{k5}{z}, ymm18, ymm31
evex_5437:
  {evex} vpsllvq ymm17{k6}, ymm18, ymm31
evex_5438:
  {evex} vpsllvq ymm17{k6}{z}, ymm18, ymm31
evex_5439:
  {evex} vpsllvq ymm17{k7}, ymm18, ymm31
evex_5440:
  {evex} vpsllvq ymm17{k7}{z}, ymm18, ymm31
evex_5441:
  {evex} vpsllvq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5442:
  {evex} vpsllvq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5443:
  {evex} vpsllvq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5444:
  {evex} vpsllvq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5445:
  {evex} vpsllvq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5446:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5447:
  {evex} vpsllvq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5448:
  {evex} vpsllvq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5449:
  {evex} vpsllvq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5450:
  {evex} vpsllvq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5451:
  {evex} vpsllvq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5452:
  {evex} vpsllvq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5453:
  {evex} vpsllvq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5454:
  {evex} vpsllvq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5455:
  {evex} vpsllvq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5456:
  {evex} vpsllvq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5457:
  {evex} vpsllvq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5458:
  {evex} vpsllvq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5459:
  {evex} vpsllvq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5460:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5461:
  {evex} vpsllvq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5462:
  {evex} vpsllvq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5463:
  {evex} vpsllvq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5464:
  {evex} vpsllvq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5465:
  {evex} vpsllvq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5466:
  {evex} vpsllvq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5467:
  {evex} vpsllvq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5468:
  {evex} vpsllvq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5469:
  {evex} vpsllvq zmm17{k1}, zmm18, zmm31
evex_5470:
  {evex} vpsllvq zmm17{k1}{z}, zmm18, zmm31
evex_5471:
  {evex} vpsllvq zmm17{k2}, zmm18, zmm31
evex_5472:
  {evex} vpsllvq zmm17{k2}{z}, zmm18, zmm31
evex_5473:
  {evex} vpsllvq zmm17{k3}, zmm18, zmm31
evex_5474:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, zmm31
evex_5475:
  {evex} vpsllvq zmm17{k4}, zmm18, zmm31
evex_5476:
  {evex} vpsllvq zmm17{k4}{z}, zmm18, zmm31
evex_5477:
  {evex} vpsllvq zmm17{k5}, zmm18, zmm31
evex_5478:
  {evex} vpsllvq zmm17{k5}{z}, zmm18, zmm31
evex_5479:
  {evex} vpsllvq zmm17{k6}, zmm18, zmm31
evex_5480:
  {evex} vpsllvq zmm17{k6}{z}, zmm18, zmm31
evex_5481:
  {evex} vpsllvq zmm17{k7}, zmm18, zmm31
evex_5482:
  {evex} vpsllvq zmm17{k7}{z}, zmm18, zmm31
evex_5483:
  {evex} vpsllvq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5484:
  {evex} vpsllvq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5485:
  {evex} vpsllvq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5486:
  {evex} vpsllvq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5487:
  {evex} vpsllvq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5488:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5489:
  {evex} vpsllvq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5490:
  {evex} vpsllvq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5491:
  {evex} vpsllvq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5492:
  {evex} vpsllvq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5493:
  {evex} vpsllvq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5494:
  {evex} vpsllvq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5495:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5496:
  {evex} vpsllvq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5497:
  {evex} vpsllvq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5498:
  {evex} vpsllvq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5499:
  {evex} vpsllvq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5500:
  {evex} vpsllvq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5501:
  {evex} vpsllvq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5502:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5503:
  {evex} vpsllvq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5504:
  {evex} vpsllvq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5505:
  {evex} vpsllvq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5506:
  {evex} vpsllvq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5507:
  {evex} vpsllvq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5508:
  {evex} vpsllvq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5509:
  {evex} vpsllvq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5510:
  {evex} vpsllvq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5511:
  {evex} vpsrlvd xmm17{k1}, xmm18, xmm31
evex_5512:
  {evex} vpsrlvd xmm17{k1}{z}, xmm18, xmm31
evex_5513:
  {evex} vpsrlvd xmm17{k2}, xmm18, xmm31
evex_5514:
  {evex} vpsrlvd xmm17{k2}{z}, xmm18, xmm31
evex_5515:
  {evex} vpsrlvd xmm17{k3}, xmm18, xmm31
evex_5516:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, xmm31
evex_5517:
  {evex} vpsrlvd xmm17{k4}, xmm18, xmm31
evex_5518:
  {evex} vpsrlvd xmm17{k4}{z}, xmm18, xmm31
evex_5519:
  {evex} vpsrlvd xmm17{k5}, xmm18, xmm31
evex_5520:
  {evex} vpsrlvd xmm17{k5}{z}, xmm18, xmm31
evex_5521:
  {evex} vpsrlvd xmm17{k6}, xmm18, xmm31
evex_5522:
  {evex} vpsrlvd xmm17{k6}{z}, xmm18, xmm31
evex_5523:
  {evex} vpsrlvd xmm17{k7}, xmm18, xmm31
evex_5524:
  {evex} vpsrlvd xmm17{k7}{z}, xmm18, xmm31
evex_5525:
  {evex} vpsrlvd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5526:
  {evex} vpsrlvd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5527:
  {evex} vpsrlvd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5528:
  {evex} vpsrlvd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5529:
  {evex} vpsrlvd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5530:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5531:
  {evex} vpsrlvd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5532:
  {evex} vpsrlvd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5533:
  {evex} vpsrlvd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5534:
  {evex} vpsrlvd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5535:
  {evex} vpsrlvd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5536:
  {evex} vpsrlvd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5537:
  {evex} vpsrlvd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5538:
  {evex} vpsrlvd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5539:
  {evex} vpsrlvd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5540:
  {evex} vpsrlvd xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5541:
  {evex} vpsrlvd xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5542:
  {evex} vpsrlvd xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5543:
  {evex} vpsrlvd xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5544:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5545:
  {evex} vpsrlvd xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5546:
  {evex} vpsrlvd xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5547:
  {evex} vpsrlvd xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5548:
  {evex} vpsrlvd xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5549:
  {evex} vpsrlvd xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5550:
  {evex} vpsrlvd xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5551:
  {evex} vpsrlvd xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5552:
  {evex} vpsrlvd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5553:
  {evex} vpsrlvd ymm17{k1}, ymm18, ymm31
evex_5554:
  {evex} vpsrlvd ymm17{k1}{z}, ymm18, ymm31
evex_5555:
  {evex} vpsrlvd ymm17{k2}, ymm18, ymm31
evex_5556:
  {evex} vpsrlvd ymm17{k2}{z}, ymm18, ymm31
evex_5557:
  {evex} vpsrlvd ymm17{k3}, ymm18, ymm31
evex_5558:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, ymm31
evex_5559:
  {evex} vpsrlvd ymm17{k4}, ymm18, ymm31
evex_5560:
  {evex} vpsrlvd ymm17{k4}{z}, ymm18, ymm31
evex_5561:
  {evex} vpsrlvd ymm17{k5}, ymm18, ymm31
evex_5562:
  {evex} vpsrlvd ymm17{k5}{z}, ymm18, ymm31
evex_5563:
  {evex} vpsrlvd ymm17{k6}, ymm18, ymm31
evex_5564:
  {evex} vpsrlvd ymm17{k6}{z}, ymm18, ymm31
evex_5565:
  {evex} vpsrlvd ymm17{k7}, ymm18, ymm31
evex_5566:
  {evex} vpsrlvd ymm17{k7}{z}, ymm18, ymm31
evex_5567:
  {evex} vpsrlvd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5568:
  {evex} vpsrlvd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5569:
  {evex} vpsrlvd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5570:
  {evex} vpsrlvd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5571:
  {evex} vpsrlvd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5572:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5573:
  {evex} vpsrlvd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5574:
  {evex} vpsrlvd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5575:
  {evex} vpsrlvd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5576:
  {evex} vpsrlvd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5577:
  {evex} vpsrlvd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5578:
  {evex} vpsrlvd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5579:
  {evex} vpsrlvd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5580:
  {evex} vpsrlvd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5581:
  {evex} vpsrlvd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5582:
  {evex} vpsrlvd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5583:
  {evex} vpsrlvd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5584:
  {evex} vpsrlvd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5585:
  {evex} vpsrlvd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5586:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5587:
  {evex} vpsrlvd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5588:
  {evex} vpsrlvd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5589:
  {evex} vpsrlvd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5590:
  {evex} vpsrlvd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5591:
  {evex} vpsrlvd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5592:
  {evex} vpsrlvd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5593:
  {evex} vpsrlvd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5594:
  {evex} vpsrlvd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5595:
  {evex} vpsrlvd zmm17{k1}, zmm18, zmm31
evex_5596:
  {evex} vpsrlvd zmm17{k1}{z}, zmm18, zmm31
evex_5597:
  {evex} vpsrlvd zmm17{k2}, zmm18, zmm31
evex_5598:
  {evex} vpsrlvd zmm17{k2}{z}, zmm18, zmm31
evex_5599:
  {evex} vpsrlvd zmm17{k3}, zmm18, zmm31
evex_5600:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, zmm31
evex_5601:
  {evex} vpsrlvd zmm17{k4}, zmm18, zmm31
evex_5602:
  {evex} vpsrlvd zmm17{k4}{z}, zmm18, zmm31
evex_5603:
  {evex} vpsrlvd zmm17{k5}, zmm18, zmm31
evex_5604:
  {evex} vpsrlvd zmm17{k5}{z}, zmm18, zmm31
evex_5605:
  {evex} vpsrlvd zmm17{k6}, zmm18, zmm31
evex_5606:
  {evex} vpsrlvd zmm17{k6}{z}, zmm18, zmm31
evex_5607:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmm31
evex_5608:
  {evex} vpsrlvd zmm17{k7}{z}, zmm18, zmm31
evex_5609:
  {evex} vpsrlvd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5610:
  {evex} vpsrlvd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5611:
  {evex} vpsrlvd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5612:
  {evex} vpsrlvd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5613:
  {evex} vpsrlvd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5614:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5615:
  {evex} vpsrlvd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5616:
  {evex} vpsrlvd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5617:
  {evex} vpsrlvd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5618:
  {evex} vpsrlvd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5619:
  {evex} vpsrlvd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5620:
  {evex} vpsrlvd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5621:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5622:
  {evex} vpsrlvd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5623:
  {evex} vpsrlvd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5624:
  {evex} vpsrlvd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5625:
  {evex} vpsrlvd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5626:
  {evex} vpsrlvd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5627:
  {evex} vpsrlvd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5628:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5629:
  {evex} vpsrlvd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5630:
  {evex} vpsrlvd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5631:
  {evex} vpsrlvd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5632:
  {evex} vpsrlvd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5633:
  {evex} vpsrlvd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5634:
  {evex} vpsrlvd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5635:
  {evex} vpsrlvd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5636:
  {evex} vpsrlvd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5637:
  {evex} vpsrlvq xmm17{k1}, xmm18, xmm31
evex_5638:
  {evex} vpsrlvq xmm17{k1}{z}, xmm18, xmm31
evex_5639:
  {evex} vpsrlvq xmm17{k2}, xmm18, xmm31
evex_5640:
  {evex} vpsrlvq xmm17{k2}{z}, xmm18, xmm31
evex_5641:
  {evex} vpsrlvq xmm17{k3}, xmm18, xmm31
evex_5642:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, xmm31
evex_5643:
  {evex} vpsrlvq xmm17{k4}, xmm18, xmm31
evex_5644:
  {evex} vpsrlvq xmm17{k4}{z}, xmm18, xmm31
evex_5645:
  {evex} vpsrlvq xmm17{k5}, xmm18, xmm31
evex_5646:
  {evex} vpsrlvq xmm17{k5}{z}, xmm18, xmm31
evex_5647:
  {evex} vpsrlvq xmm17{k6}, xmm18, xmm31
evex_5648:
  {evex} vpsrlvq xmm17{k6}{z}, xmm18, xmm31
evex_5649:
  {evex} vpsrlvq xmm17{k7}, xmm18, xmm31
evex_5650:
  {evex} vpsrlvq xmm17{k7}{z}, xmm18, xmm31
evex_5651:
  {evex} vpsrlvq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5652:
  {evex} vpsrlvq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5653:
  {evex} vpsrlvq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5654:
  {evex} vpsrlvq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5655:
  {evex} vpsrlvq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5656:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5657:
  {evex} vpsrlvq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5658:
  {evex} vpsrlvq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5659:
  {evex} vpsrlvq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5660:
  {evex} vpsrlvq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5661:
  {evex} vpsrlvq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5662:
  {evex} vpsrlvq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5663:
  {evex} vpsrlvq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5664:
  {evex} vpsrlvq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5665:
  {evex} vpsrlvq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5666:
  {evex} vpsrlvq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5667:
  {evex} vpsrlvq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5668:
  {evex} vpsrlvq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5669:
  {evex} vpsrlvq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5670:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5671:
  {evex} vpsrlvq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5672:
  {evex} vpsrlvq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5673:
  {evex} vpsrlvq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5674:
  {evex} vpsrlvq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5675:
  {evex} vpsrlvq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5676:
  {evex} vpsrlvq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5677:
  {evex} vpsrlvq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5678:
  {evex} vpsrlvq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5679:
  {evex} vpsrlvq ymm17{k1}, ymm18, ymm31
evex_5680:
  {evex} vpsrlvq ymm17{k1}{z}, ymm18, ymm31
evex_5681:
  {evex} vpsrlvq ymm17{k2}, ymm18, ymm31
evex_5682:
  {evex} vpsrlvq ymm17{k2}{z}, ymm18, ymm31
evex_5683:
  {evex} vpsrlvq ymm17{k3}, ymm18, ymm31
evex_5684:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, ymm31
evex_5685:
  {evex} vpsrlvq ymm17{k4}, ymm18, ymm31
evex_5686:
  {evex} vpsrlvq ymm17{k4}{z}, ymm18, ymm31
evex_5687:
  {evex} vpsrlvq ymm17{k5}, ymm18, ymm31
evex_5688:
  {evex} vpsrlvq ymm17{k5}{z}, ymm18, ymm31
evex_5689:
  {evex} vpsrlvq ymm17{k6}, ymm18, ymm31
evex_5690:
  {evex} vpsrlvq ymm17{k6}{z}, ymm18, ymm31
evex_5691:
  {evex} vpsrlvq ymm17{k7}, ymm18, ymm31
evex_5692:
  {evex} vpsrlvq ymm17{k7}{z}, ymm18, ymm31
evex_5693:
  {evex} vpsrlvq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5694:
  {evex} vpsrlvq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5695:
  {evex} vpsrlvq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5696:
  {evex} vpsrlvq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5697:
  {evex} vpsrlvq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5698:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5699:
  {evex} vpsrlvq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5700:
  {evex} vpsrlvq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5701:
  {evex} vpsrlvq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5702:
  {evex} vpsrlvq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5703:
  {evex} vpsrlvq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5704:
  {evex} vpsrlvq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5705:
  {evex} vpsrlvq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5706:
  {evex} vpsrlvq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5707:
  {evex} vpsrlvq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5708:
  {evex} vpsrlvq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5709:
  {evex} vpsrlvq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5710:
  {evex} vpsrlvq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5711:
  {evex} vpsrlvq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5712:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5713:
  {evex} vpsrlvq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5714:
  {evex} vpsrlvq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5715:
  {evex} vpsrlvq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5716:
  {evex} vpsrlvq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5717:
  {evex} vpsrlvq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5718:
  {evex} vpsrlvq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5719:
  {evex} vpsrlvq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5720:
  {evex} vpsrlvq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5721:
  {evex} vpsrlvq zmm17{k1}, zmm18, zmm31
evex_5722:
  {evex} vpsrlvq zmm17{k1}{z}, zmm18, zmm31
evex_5723:
  {evex} vpsrlvq zmm17{k2}, zmm18, zmm31
evex_5724:
  {evex} vpsrlvq zmm17{k2}{z}, zmm18, zmm31
evex_5725:
  {evex} vpsrlvq zmm17{k3}, zmm18, zmm31
evex_5726:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, zmm31
evex_5727:
  {evex} vpsrlvq zmm17{k4}, zmm18, zmm31
evex_5728:
  {evex} vpsrlvq zmm17{k4}{z}, zmm18, zmm31
evex_5729:
  {evex} vpsrlvq zmm17{k5}, zmm18, zmm31
evex_5730:
  {evex} vpsrlvq zmm17{k5}{z}, zmm18, zmm31
evex_5731:
  {evex} vpsrlvq zmm17{k6}, zmm18, zmm31
evex_5732:
  {evex} vpsrlvq zmm17{k6}{z}, zmm18, zmm31
evex_5733:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmm31
evex_5734:
  {evex} vpsrlvq zmm17{k7}{z}, zmm18, zmm31
evex_5735:
  {evex} vpsrlvq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5736:
  {evex} vpsrlvq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5737:
  {evex} vpsrlvq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5738:
  {evex} vpsrlvq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5739:
  {evex} vpsrlvq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5740:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5741:
  {evex} vpsrlvq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5742:
  {evex} vpsrlvq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5743:
  {evex} vpsrlvq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5744:
  {evex} vpsrlvq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5745:
  {evex} vpsrlvq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5746:
  {evex} vpsrlvq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5747:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5748:
  {evex} vpsrlvq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5749:
  {evex} vpsrlvq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5750:
  {evex} vpsrlvq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5751:
  {evex} vpsrlvq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5752:
  {evex} vpsrlvq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5753:
  {evex} vpsrlvq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5754:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5755:
  {evex} vpsrlvq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5756:
  {evex} vpsrlvq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5757:
  {evex} vpsrlvq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5758:
  {evex} vpsrlvq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5759:
  {evex} vpsrlvq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5760:
  {evex} vpsrlvq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5761:
  {evex} vpsrlvq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5762:
  {evex} vpsrlvq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_5763:
  {evex} vpsravd xmm17{k1}, xmm18, xmm31
evex_5764:
  {evex} vpsravd xmm17{k1}{z}, xmm18, xmm31
evex_5765:
  {evex} vpsravd xmm17{k2}, xmm18, xmm31
evex_5766:
  {evex} vpsravd xmm17{k2}{z}, xmm18, xmm31
evex_5767:
  {evex} vpsravd xmm17{k3}, xmm18, xmm31
evex_5768:
  {evex} vpsravd xmm17{k3}{z}, xmm18, xmm31
evex_5769:
  {evex} vpsravd xmm17{k4}, xmm18, xmm31
evex_5770:
  {evex} vpsravd xmm17{k4}{z}, xmm18, xmm31
evex_5771:
  {evex} vpsravd xmm17{k5}, xmm18, xmm31
evex_5772:
  {evex} vpsravd xmm17{k5}{z}, xmm18, xmm31
evex_5773:
  {evex} vpsravd xmm17{k6}, xmm18, xmm31
evex_5774:
  {evex} vpsravd xmm17{k6}{z}, xmm18, xmm31
evex_5775:
  {evex} vpsravd xmm17{k7}, xmm18, xmm31
evex_5776:
  {evex} vpsravd xmm17{k7}{z}, xmm18, xmm31
evex_5777:
  {evex} vpsravd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5778:
  {evex} vpsravd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5779:
  {evex} vpsravd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5780:
  {evex} vpsravd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5781:
  {evex} vpsravd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5782:
  {evex} vpsravd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5783:
  {evex} vpsravd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5784:
  {evex} vpsravd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5785:
  {evex} vpsravd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5786:
  {evex} vpsravd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5787:
  {evex} vpsravd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5788:
  {evex} vpsravd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5789:
  {evex} vpsravd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5790:
  {evex} vpsravd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5791:
  {evex} vpsravd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5792:
  {evex} vpsravd xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5793:
  {evex} vpsravd xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5794:
  {evex} vpsravd xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5795:
  {evex} vpsravd xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5796:
  {evex} vpsravd xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5797:
  {evex} vpsravd xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5798:
  {evex} vpsravd xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5799:
  {evex} vpsravd xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5800:
  {evex} vpsravd xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5801:
  {evex} vpsravd xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5802:
  {evex} vpsravd xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5803:
  {evex} vpsravd xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5804:
  {evex} vpsravd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_5805:
  {evex} vpsravd ymm17{k1}, ymm18, ymm31
evex_5806:
  {evex} vpsravd ymm17{k1}{z}, ymm18, ymm31
evex_5807:
  {evex} vpsravd ymm17{k2}, ymm18, ymm31
evex_5808:
  {evex} vpsravd ymm17{k2}{z}, ymm18, ymm31
evex_5809:
  {evex} vpsravd ymm17{k3}, ymm18, ymm31
evex_5810:
  {evex} vpsravd ymm17{k3}{z}, ymm18, ymm31
evex_5811:
  {evex} vpsravd ymm17{k4}, ymm18, ymm31
evex_5812:
  {evex} vpsravd ymm17{k4}{z}, ymm18, ymm31
evex_5813:
  {evex} vpsravd ymm17{k5}, ymm18, ymm31
evex_5814:
  {evex} vpsravd ymm17{k5}{z}, ymm18, ymm31
evex_5815:
  {evex} vpsravd ymm17{k6}, ymm18, ymm31
evex_5816:
  {evex} vpsravd ymm17{k6}{z}, ymm18, ymm31
evex_5817:
  {evex} vpsravd ymm17{k7}, ymm18, ymm31
evex_5818:
  {evex} vpsravd ymm17{k7}{z}, ymm18, ymm31
evex_5819:
  {evex} vpsravd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5820:
  {evex} vpsravd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5821:
  {evex} vpsravd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5822:
  {evex} vpsravd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5823:
  {evex} vpsravd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5824:
  {evex} vpsravd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5825:
  {evex} vpsravd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5826:
  {evex} vpsravd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5827:
  {evex} vpsravd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5828:
  {evex} vpsravd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5829:
  {evex} vpsravd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5830:
  {evex} vpsravd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5831:
  {evex} vpsravd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5832:
  {evex} vpsravd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5833:
  {evex} vpsravd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5834:
  {evex} vpsravd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5835:
  {evex} vpsravd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5836:
  {evex} vpsravd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5837:
  {evex} vpsravd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5838:
  {evex} vpsravd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5839:
  {evex} vpsravd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5840:
  {evex} vpsravd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5841:
  {evex} vpsravd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5842:
  {evex} vpsravd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5843:
  {evex} vpsravd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5844:
  {evex} vpsravd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5845:
  {evex} vpsravd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5846:
  {evex} vpsravd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_5847:
  {evex} vpsravd zmm17{k1}, zmm18, zmm31
evex_5848:
  {evex} vpsravd zmm17{k1}{z}, zmm18, zmm31
evex_5849:
  {evex} vpsravd zmm17{k2}, zmm18, zmm31
evex_5850:
  {evex} vpsravd zmm17{k2}{z}, zmm18, zmm31
evex_5851:
  {evex} vpsravd zmm17{k3}, zmm18, zmm31
evex_5852:
  {evex} vpsravd zmm17{k3}{z}, zmm18, zmm31
evex_5853:
  {evex} vpsravd zmm17{k4}, zmm18, zmm31
evex_5854:
  {evex} vpsravd zmm17{k4}{z}, zmm18, zmm31
evex_5855:
  {evex} vpsravd zmm17{k5}, zmm18, zmm31
evex_5856:
  {evex} vpsravd zmm17{k5}{z}, zmm18, zmm31
evex_5857:
  {evex} vpsravd zmm17{k6}, zmm18, zmm31
evex_5858:
  {evex} vpsravd zmm17{k6}{z}, zmm18, zmm31
evex_5859:
  {evex} vpsravd zmm17{k7}, zmm18, zmm31
evex_5860:
  {evex} vpsravd zmm17{k7}{z}, zmm18, zmm31
evex_5861:
  {evex} vpsravd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5862:
  {evex} vpsravd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5863:
  {evex} vpsravd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5864:
  {evex} vpsravd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5865:
  {evex} vpsravd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5866:
  {evex} vpsravd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5867:
  {evex} vpsravd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5868:
  {evex} vpsravd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5869:
  {evex} vpsravd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5870:
  {evex} vpsravd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5871:
  {evex} vpsravd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5872:
  {evex} vpsravd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5873:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5874:
  {evex} vpsravd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5875:
  {evex} vpsravd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5876:
  {evex} vpsravd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5877:
  {evex} vpsravd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5878:
  {evex} vpsravd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5879:
  {evex} vpsravd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5880:
  {evex} vpsravd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5881:
  {evex} vpsravd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5882:
  {evex} vpsravd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5883:
  {evex} vpsravd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5884:
  {evex} vpsravd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5885:
  {evex} vpsravd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5886:
  {evex} vpsravd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5887:
  {evex} vpsravd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5888:
  {evex} vpsravd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_5889:
  {evex} vpsravq xmm17{k1}, xmm18, xmm31
evex_5890:
  {evex} vpsravq xmm17{k1}{z}, xmm18, xmm31
evex_5891:
  {evex} vpsravq xmm17{k2}, xmm18, xmm31
evex_5892:
  {evex} vpsravq xmm17{k2}{z}, xmm18, xmm31
evex_5893:
  {evex} vpsravq xmm17{k3}, xmm18, xmm31
evex_5894:
  {evex} vpsravq xmm17{k3}{z}, xmm18, xmm31
evex_5895:
  {evex} vpsravq xmm17{k4}, xmm18, xmm31
evex_5896:
  {evex} vpsravq xmm17{k4}{z}, xmm18, xmm31
evex_5897:
  {evex} vpsravq xmm17{k5}, xmm18, xmm31
evex_5898:
  {evex} vpsravq xmm17{k5}{z}, xmm18, xmm31
evex_5899:
  {evex} vpsravq xmm17{k6}, xmm18, xmm31
evex_5900:
  {evex} vpsravq xmm17{k6}{z}, xmm18, xmm31
evex_5901:
  {evex} vpsravq xmm17{k7}, xmm18, xmm31
evex_5902:
  {evex} vpsravq xmm17{k7}{z}, xmm18, xmm31
evex_5903:
  {evex} vpsravq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5904:
  {evex} vpsravq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5905:
  {evex} vpsravq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5906:
  {evex} vpsravq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5907:
  {evex} vpsravq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5908:
  {evex} vpsravq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5909:
  {evex} vpsravq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5910:
  {evex} vpsravq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5911:
  {evex} vpsravq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5912:
  {evex} vpsravq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5913:
  {evex} vpsravq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5914:
  {evex} vpsravq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5915:
  {evex} vpsravq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5916:
  {evex} vpsravq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_5917:
  {evex} vpsravq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5918:
  {evex} vpsravq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5919:
  {evex} vpsravq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5920:
  {evex} vpsravq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5921:
  {evex} vpsravq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5922:
  {evex} vpsravq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5923:
  {evex} vpsravq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5924:
  {evex} vpsravq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5925:
  {evex} vpsravq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5926:
  {evex} vpsravq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5927:
  {evex} vpsravq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5928:
  {evex} vpsravq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5929:
  {evex} vpsravq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5930:
  {evex} vpsravq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_5931:
  {evex} vpsravq ymm17{k1}, ymm18, ymm31
evex_5932:
  {evex} vpsravq ymm17{k1}{z}, ymm18, ymm31
evex_5933:
  {evex} vpsravq ymm17{k2}, ymm18, ymm31
evex_5934:
  {evex} vpsravq ymm17{k2}{z}, ymm18, ymm31
evex_5935:
  {evex} vpsravq ymm17{k3}, ymm18, ymm31
evex_5936:
  {evex} vpsravq ymm17{k3}{z}, ymm18, ymm31
evex_5937:
  {evex} vpsravq ymm17{k4}, ymm18, ymm31
evex_5938:
  {evex} vpsravq ymm17{k4}{z}, ymm18, ymm31
evex_5939:
  {evex} vpsravq ymm17{k5}, ymm18, ymm31
evex_5940:
  {evex} vpsravq ymm17{k5}{z}, ymm18, ymm31
evex_5941:
  {evex} vpsravq ymm17{k6}, ymm18, ymm31
evex_5942:
  {evex} vpsravq ymm17{k6}{z}, ymm18, ymm31
evex_5943:
  {evex} vpsravq ymm17{k7}, ymm18, ymm31
evex_5944:
  {evex} vpsravq ymm17{k7}{z}, ymm18, ymm31
evex_5945:
  {evex} vpsravq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5946:
  {evex} vpsravq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5947:
  {evex} vpsravq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5948:
  {evex} vpsravq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5949:
  {evex} vpsravq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5950:
  {evex} vpsravq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5951:
  {evex} vpsravq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5952:
  {evex} vpsravq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5953:
  {evex} vpsravq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5954:
  {evex} vpsravq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5955:
  {evex} vpsravq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5956:
  {evex} vpsravq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5957:
  {evex} vpsravq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5958:
  {evex} vpsravq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_5959:
  {evex} vpsravq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5960:
  {evex} vpsravq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5961:
  {evex} vpsravq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5962:
  {evex} vpsravq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5963:
  {evex} vpsravq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5964:
  {evex} vpsravq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5965:
  {evex} vpsravq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5966:
  {evex} vpsravq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5967:
  {evex} vpsravq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5968:
  {evex} vpsravq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5969:
  {evex} vpsravq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5970:
  {evex} vpsravq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5971:
  {evex} vpsravq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5972:
  {evex} vpsravq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_5973:
  {evex} vpsravq zmm17{k1}, zmm18, zmm31
evex_5974:
  {evex} vpsravq zmm17{k1}{z}, zmm18, zmm31
evex_5975:
  {evex} vpsravq zmm17{k2}, zmm18, zmm31
evex_5976:
  {evex} vpsravq zmm17{k2}{z}, zmm18, zmm31
evex_5977:
  {evex} vpsravq zmm17{k3}, zmm18, zmm31
evex_5978:
  {evex} vpsravq zmm17{k3}{z}, zmm18, zmm31
evex_5979:
  {evex} vpsravq zmm17{k4}, zmm18, zmm31
evex_5980:
  {evex} vpsravq zmm17{k4}{z}, zmm18, zmm31
evex_5981:
  {evex} vpsravq zmm17{k5}, zmm18, zmm31
evex_5982:
  {evex} vpsravq zmm17{k5}{z}, zmm18, zmm31
evex_5983:
  {evex} vpsravq zmm17{k6}, zmm18, zmm31
evex_5984:
  {evex} vpsravq zmm17{k6}{z}, zmm18, zmm31
evex_5985:
  {evex} vpsravq zmm17{k7}, zmm18, zmm31
evex_5986:
  {evex} vpsravq zmm17{k7}{z}, zmm18, zmm31
evex_5987:
  {evex} vpsravq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5988:
  {evex} vpsravq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5989:
  {evex} vpsravq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5990:
  {evex} vpsravq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5991:
  {evex} vpsravq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5992:
  {evex} vpsravq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5993:
  {evex} vpsravq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5994:
  {evex} vpsravq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5995:
  {evex} vpsravq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5996:
  {evex} vpsravq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5997:
  {evex} vpsravq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5998:
  {evex} vpsravq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_5999:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6000:
  {evex} vpsravq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6001:
  {evex} vpsravq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6002:
  {evex} vpsravq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6003:
  {evex} vpsravq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6004:
  {evex} vpsravq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6005:
  {evex} vpsravq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6006:
  {evex} vpsravq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6007:
  {evex} vpsravq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6008:
  {evex} vpsravq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6009:
  {evex} vpsravq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6010:
  {evex} vpsravq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6011:
  {evex} vpsravq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6012:
  {evex} vpsravq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6013:
  {evex} vpsravq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6014:
  {evex} vpsravq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6015:
  {evex} vprolvd xmm17{k1}, xmm18, xmm31
evex_6016:
  {evex} vprolvd xmm17{k1}{z}, xmm18, xmm31
evex_6017:
  {evex} vprolvd xmm17{k2}, xmm18, xmm31
evex_6018:
  {evex} vprolvd xmm17{k2}{z}, xmm18, xmm31
evex_6019:
  {evex} vprolvd xmm17{k3}, xmm18, xmm31
evex_6020:
  {evex} vprolvd xmm17{k3}{z}, xmm18, xmm31
evex_6021:
  {evex} vprolvd xmm17{k4}, xmm18, xmm31
evex_6022:
  {evex} vprolvd xmm17{k4}{z}, xmm18, xmm31
evex_6023:
  {evex} vprolvd xmm17{k5}, xmm18, xmm31
evex_6024:
  {evex} vprolvd xmm17{k5}{z}, xmm18, xmm31
evex_6025:
  {evex} vprolvd xmm17{k6}, xmm18, xmm31
evex_6026:
  {evex} vprolvd xmm17{k6}{z}, xmm18, xmm31
evex_6027:
  {evex} vprolvd xmm17{k7}, xmm18, xmm31
evex_6028:
  {evex} vprolvd xmm17{k7}{z}, xmm18, xmm31
evex_6029:
  {evex} vprolvd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6030:
  {evex} vprolvd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6031:
  {evex} vprolvd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6032:
  {evex} vprolvd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6033:
  {evex} vprolvd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6034:
  {evex} vprolvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6035:
  {evex} vprolvd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6036:
  {evex} vprolvd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6037:
  {evex} vprolvd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6038:
  {evex} vprolvd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6039:
  {evex} vprolvd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6040:
  {evex} vprolvd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6041:
  {evex} vprolvd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6042:
  {evex} vprolvd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6043:
  {evex} vprolvd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6044:
  {evex} vprolvd xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6045:
  {evex} vprolvd xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6046:
  {evex} vprolvd xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6047:
  {evex} vprolvd xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6048:
  {evex} vprolvd xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6049:
  {evex} vprolvd xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6050:
  {evex} vprolvd xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6051:
  {evex} vprolvd xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6052:
  {evex} vprolvd xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6053:
  {evex} vprolvd xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6054:
  {evex} vprolvd xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6055:
  {evex} vprolvd xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6056:
  {evex} vprolvd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6057:
  {evex} vprolvd ymm17{k1}, ymm18, ymm31
evex_6058:
  {evex} vprolvd ymm17{k1}{z}, ymm18, ymm31
evex_6059:
  {evex} vprolvd ymm17{k2}, ymm18, ymm31
evex_6060:
  {evex} vprolvd ymm17{k2}{z}, ymm18, ymm31
evex_6061:
  {evex} vprolvd ymm17{k3}, ymm18, ymm31
evex_6062:
  {evex} vprolvd ymm17{k3}{z}, ymm18, ymm31
evex_6063:
  {evex} vprolvd ymm17{k4}, ymm18, ymm31
evex_6064:
  {evex} vprolvd ymm17{k4}{z}, ymm18, ymm31
evex_6065:
  {evex} vprolvd ymm17{k5}, ymm18, ymm31
evex_6066:
  {evex} vprolvd ymm17{k5}{z}, ymm18, ymm31
evex_6067:
  {evex} vprolvd ymm17{k6}, ymm18, ymm31
evex_6068:
  {evex} vprolvd ymm17{k6}{z}, ymm18, ymm31
evex_6069:
  {evex} vprolvd ymm17{k7}, ymm18, ymm31
evex_6070:
  {evex} vprolvd ymm17{k7}{z}, ymm18, ymm31
evex_6071:
  {evex} vprolvd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6072:
  {evex} vprolvd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6073:
  {evex} vprolvd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6074:
  {evex} vprolvd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6075:
  {evex} vprolvd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6076:
  {evex} vprolvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6077:
  {evex} vprolvd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6078:
  {evex} vprolvd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6079:
  {evex} vprolvd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6080:
  {evex} vprolvd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6081:
  {evex} vprolvd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6082:
  {evex} vprolvd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6083:
  {evex} vprolvd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6084:
  {evex} vprolvd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6085:
  {evex} vprolvd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6086:
  {evex} vprolvd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6087:
  {evex} vprolvd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6088:
  {evex} vprolvd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6089:
  {evex} vprolvd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6090:
  {evex} vprolvd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6091:
  {evex} vprolvd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6092:
  {evex} vprolvd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6093:
  {evex} vprolvd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6094:
  {evex} vprolvd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6095:
  {evex} vprolvd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6096:
  {evex} vprolvd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6097:
  {evex} vprolvd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6098:
  {evex} vprolvd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6099:
  {evex} vprolvd zmm17{k1}, zmm18, zmm31
evex_6100:
  {evex} vprolvd zmm17{k1}{z}, zmm18, zmm31
evex_6101:
  {evex} vprolvd zmm17{k2}, zmm18, zmm31
evex_6102:
  {evex} vprolvd zmm17{k2}{z}, zmm18, zmm31
evex_6103:
  {evex} vprolvd zmm17{k3}, zmm18, zmm31
evex_6104:
  {evex} vprolvd zmm17{k3}{z}, zmm18, zmm31
evex_6105:
  {evex} vprolvd zmm17{k4}, zmm18, zmm31
evex_6106:
  {evex} vprolvd zmm17{k4}{z}, zmm18, zmm31
evex_6107:
  {evex} vprolvd zmm17{k5}, zmm18, zmm31
evex_6108:
  {evex} vprolvd zmm17{k5}{z}, zmm18, zmm31
evex_6109:
  {evex} vprolvd zmm17{k6}, zmm18, zmm31
evex_6110:
  {evex} vprolvd zmm17{k6}{z}, zmm18, zmm31
evex_6111:
  {evex} vprolvd zmm17{k7}, zmm18, zmm31
evex_6112:
  {evex} vprolvd zmm17{k7}{z}, zmm18, zmm31
evex_6113:
  {evex} vprolvd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6114:
  {evex} vprolvd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6115:
  {evex} vprolvd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6116:
  {evex} vprolvd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6117:
  {evex} vprolvd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6118:
  {evex} vprolvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6119:
  {evex} vprolvd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6120:
  {evex} vprolvd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6121:
  {evex} vprolvd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6122:
  {evex} vprolvd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6123:
  {evex} vprolvd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6124:
  {evex} vprolvd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6125:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6126:
  {evex} vprolvd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6127:
  {evex} vprolvd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6128:
  {evex} vprolvd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6129:
  {evex} vprolvd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6130:
  {evex} vprolvd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6131:
  {evex} vprolvd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6132:
  {evex} vprolvd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6133:
  {evex} vprolvd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6134:
  {evex} vprolvd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6135:
  {evex} vprolvd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6136:
  {evex} vprolvd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6137:
  {evex} vprolvd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6138:
  {evex} vprolvd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6139:
  {evex} vprolvd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6140:
  {evex} vprolvd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6141:
  {evex} vprolvq xmm17{k1}, xmm18, xmm31
evex_6142:
  {evex} vprolvq xmm17{k1}{z}, xmm18, xmm31
evex_6143:
  {evex} vprolvq xmm17{k2}, xmm18, xmm31
evex_6144:
  {evex} vprolvq xmm17{k2}{z}, xmm18, xmm31
evex_6145:
  {evex} vprolvq xmm17{k3}, xmm18, xmm31
evex_6146:
  {evex} vprolvq xmm17{k3}{z}, xmm18, xmm31
evex_6147:
  {evex} vprolvq xmm17{k4}, xmm18, xmm31
evex_6148:
  {evex} vprolvq xmm17{k4}{z}, xmm18, xmm31
evex_6149:
  {evex} vprolvq xmm17{k5}, xmm18, xmm31
evex_6150:
  {evex} vprolvq xmm17{k5}{z}, xmm18, xmm31
evex_6151:
  {evex} vprolvq xmm17{k6}, xmm18, xmm31
evex_6152:
  {evex} vprolvq xmm17{k6}{z}, xmm18, xmm31
evex_6153:
  {evex} vprolvq xmm17{k7}, xmm18, xmm31
evex_6154:
  {evex} vprolvq xmm17{k7}{z}, xmm18, xmm31
evex_6155:
  {evex} vprolvq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6156:
  {evex} vprolvq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6157:
  {evex} vprolvq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6158:
  {evex} vprolvq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6159:
  {evex} vprolvq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6160:
  {evex} vprolvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6161:
  {evex} vprolvq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6162:
  {evex} vprolvq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6163:
  {evex} vprolvq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6164:
  {evex} vprolvq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6165:
  {evex} vprolvq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6166:
  {evex} vprolvq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6167:
  {evex} vprolvq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6168:
  {evex} vprolvq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6169:
  {evex} vprolvq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6170:
  {evex} vprolvq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6171:
  {evex} vprolvq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6172:
  {evex} vprolvq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6173:
  {evex} vprolvq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6174:
  {evex} vprolvq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6175:
  {evex} vprolvq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6176:
  {evex} vprolvq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6177:
  {evex} vprolvq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6178:
  {evex} vprolvq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6179:
  {evex} vprolvq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6180:
  {evex} vprolvq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6181:
  {evex} vprolvq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6182:
  {evex} vprolvq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6183:
  {evex} vprolvq ymm17{k1}, ymm18, ymm31
evex_6184:
  {evex} vprolvq ymm17{k1}{z}, ymm18, ymm31
evex_6185:
  {evex} vprolvq ymm17{k2}, ymm18, ymm31
evex_6186:
  {evex} vprolvq ymm17{k2}{z}, ymm18, ymm31
evex_6187:
  {evex} vprolvq ymm17{k3}, ymm18, ymm31
evex_6188:
  {evex} vprolvq ymm17{k3}{z}, ymm18, ymm31
evex_6189:
  {evex} vprolvq ymm17{k4}, ymm18, ymm31
evex_6190:
  {evex} vprolvq ymm17{k4}{z}, ymm18, ymm31
evex_6191:
  {evex} vprolvq ymm17{k5}, ymm18, ymm31
evex_6192:
  {evex} vprolvq ymm17{k5}{z}, ymm18, ymm31
evex_6193:
  {evex} vprolvq ymm17{k6}, ymm18, ymm31
evex_6194:
  {evex} vprolvq ymm17{k6}{z}, ymm18, ymm31
evex_6195:
  {evex} vprolvq ymm17{k7}, ymm18, ymm31
evex_6196:
  {evex} vprolvq ymm17{k7}{z}, ymm18, ymm31
evex_6197:
  {evex} vprolvq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6198:
  {evex} vprolvq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6199:
  {evex} vprolvq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6200:
  {evex} vprolvq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6201:
  {evex} vprolvq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6202:
  {evex} vprolvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6203:
  {evex} vprolvq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6204:
  {evex} vprolvq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6205:
  {evex} vprolvq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6206:
  {evex} vprolvq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6207:
  {evex} vprolvq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6208:
  {evex} vprolvq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6209:
  {evex} vprolvq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6210:
  {evex} vprolvq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6211:
  {evex} vprolvq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6212:
  {evex} vprolvq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6213:
  {evex} vprolvq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6214:
  {evex} vprolvq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6215:
  {evex} vprolvq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6216:
  {evex} vprolvq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6217:
  {evex} vprolvq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6218:
  {evex} vprolvq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6219:
  {evex} vprolvq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6220:
  {evex} vprolvq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6221:
  {evex} vprolvq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6222:
  {evex} vprolvq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6223:
  {evex} vprolvq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6224:
  {evex} vprolvq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6225:
  {evex} vprolvq zmm17{k1}, zmm18, zmm31
evex_6226:
  {evex} vprolvq zmm17{k1}{z}, zmm18, zmm31
evex_6227:
  {evex} vprolvq zmm17{k2}, zmm18, zmm31
evex_6228:
  {evex} vprolvq zmm17{k2}{z}, zmm18, zmm31
evex_6229:
  {evex} vprolvq zmm17{k3}, zmm18, zmm31
evex_6230:
  {evex} vprolvq zmm17{k3}{z}, zmm18, zmm31
evex_6231:
  {evex} vprolvq zmm17{k4}, zmm18, zmm31
evex_6232:
  {evex} vprolvq zmm17{k4}{z}, zmm18, zmm31
evex_6233:
  {evex} vprolvq zmm17{k5}, zmm18, zmm31
evex_6234:
  {evex} vprolvq zmm17{k5}{z}, zmm18, zmm31
evex_6235:
  {evex} vprolvq zmm17{k6}, zmm18, zmm31
evex_6236:
  {evex} vprolvq zmm17{k6}{z}, zmm18, zmm31
evex_6237:
  {evex} vprolvq zmm17{k7}, zmm18, zmm31
evex_6238:
  {evex} vprolvq zmm17{k7}{z}, zmm18, zmm31
evex_6239:
  {evex} vprolvq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6240:
  {evex} vprolvq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6241:
  {evex} vprolvq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6242:
  {evex} vprolvq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6243:
  {evex} vprolvq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6244:
  {evex} vprolvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6245:
  {evex} vprolvq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6246:
  {evex} vprolvq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6247:
  {evex} vprolvq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6248:
  {evex} vprolvq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6249:
  {evex} vprolvq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6250:
  {evex} vprolvq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6251:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6252:
  {evex} vprolvq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6253:
  {evex} vprolvq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6254:
  {evex} vprolvq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6255:
  {evex} vprolvq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6256:
  {evex} vprolvq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6257:
  {evex} vprolvq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6258:
  {evex} vprolvq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6259:
  {evex} vprolvq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6260:
  {evex} vprolvq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6261:
  {evex} vprolvq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6262:
  {evex} vprolvq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6263:
  {evex} vprolvq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6264:
  {evex} vprolvq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6265:
  {evex} vprolvq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6266:
  {evex} vprolvq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6267:
  {evex} vprorvd xmm17{k1}, xmm18, xmm31
evex_6268:
  {evex} vprorvd xmm17{k1}{z}, xmm18, xmm31
evex_6269:
  {evex} vprorvd xmm17{k2}, xmm18, xmm31
evex_6270:
  {evex} vprorvd xmm17{k2}{z}, xmm18, xmm31
evex_6271:
  {evex} vprorvd xmm17{k3}, xmm18, xmm31
evex_6272:
  {evex} vprorvd xmm17{k3}{z}, xmm18, xmm31
evex_6273:
  {evex} vprorvd xmm17{k4}, xmm18, xmm31
evex_6274:
  {evex} vprorvd xmm17{k4}{z}, xmm18, xmm31
evex_6275:
  {evex} vprorvd xmm17{k5}, xmm18, xmm31
evex_6276:
  {evex} vprorvd xmm17{k5}{z}, xmm18, xmm31
evex_6277:
  {evex} vprorvd xmm17{k6}, xmm18, xmm31
evex_6278:
  {evex} vprorvd xmm17{k6}{z}, xmm18, xmm31
evex_6279:
  {evex} vprorvd xmm17{k7}, xmm18, xmm31
evex_6280:
  {evex} vprorvd xmm17{k7}{z}, xmm18, xmm31
evex_6281:
  {evex} vprorvd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6282:
  {evex} vprorvd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6283:
  {evex} vprorvd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6284:
  {evex} vprorvd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6285:
  {evex} vprorvd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6286:
  {evex} vprorvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6287:
  {evex} vprorvd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6288:
  {evex} vprorvd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6289:
  {evex} vprorvd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6290:
  {evex} vprorvd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6291:
  {evex} vprorvd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6292:
  {evex} vprorvd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6293:
  {evex} vprorvd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6294:
  {evex} vprorvd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6295:
  {evex} vprorvd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6296:
  {evex} vprorvd xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6297:
  {evex} vprorvd xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6298:
  {evex} vprorvd xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6299:
  {evex} vprorvd xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6300:
  {evex} vprorvd xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6301:
  {evex} vprorvd xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6302:
  {evex} vprorvd xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6303:
  {evex} vprorvd xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6304:
  {evex} vprorvd xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6305:
  {evex} vprorvd xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6306:
  {evex} vprorvd xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6307:
  {evex} vprorvd xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6308:
  {evex} vprorvd xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6309:
  {evex} vprorvd ymm17{k1}, ymm18, ymm31
evex_6310:
  {evex} vprorvd ymm17{k1}{z}, ymm18, ymm31
evex_6311:
  {evex} vprorvd ymm17{k2}, ymm18, ymm31
evex_6312:
  {evex} vprorvd ymm17{k2}{z}, ymm18, ymm31
evex_6313:
  {evex} vprorvd ymm17{k3}, ymm18, ymm31
evex_6314:
  {evex} vprorvd ymm17{k3}{z}, ymm18, ymm31
evex_6315:
  {evex} vprorvd ymm17{k4}, ymm18, ymm31
evex_6316:
  {evex} vprorvd ymm17{k4}{z}, ymm18, ymm31
evex_6317:
  {evex} vprorvd ymm17{k5}, ymm18, ymm31
evex_6318:
  {evex} vprorvd ymm17{k5}{z}, ymm18, ymm31
evex_6319:
  {evex} vprorvd ymm17{k6}, ymm18, ymm31
evex_6320:
  {evex} vprorvd ymm17{k6}{z}, ymm18, ymm31
evex_6321:
  {evex} vprorvd ymm17{k7}, ymm18, ymm31
evex_6322:
  {evex} vprorvd ymm17{k7}{z}, ymm18, ymm31
evex_6323:
  {evex} vprorvd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6324:
  {evex} vprorvd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6325:
  {evex} vprorvd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6326:
  {evex} vprorvd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6327:
  {evex} vprorvd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6328:
  {evex} vprorvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6329:
  {evex} vprorvd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6330:
  {evex} vprorvd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6331:
  {evex} vprorvd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6332:
  {evex} vprorvd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6333:
  {evex} vprorvd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6334:
  {evex} vprorvd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6335:
  {evex} vprorvd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6336:
  {evex} vprorvd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6337:
  {evex} vprorvd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6338:
  {evex} vprorvd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6339:
  {evex} vprorvd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6340:
  {evex} vprorvd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6341:
  {evex} vprorvd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6342:
  {evex} vprorvd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6343:
  {evex} vprorvd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6344:
  {evex} vprorvd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6345:
  {evex} vprorvd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6346:
  {evex} vprorvd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6347:
  {evex} vprorvd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6348:
  {evex} vprorvd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6349:
  {evex} vprorvd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6350:
  {evex} vprorvd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6351:
  {evex} vprorvd zmm17{k1}, zmm18, zmm31
evex_6352:
  {evex} vprorvd zmm17{k1}{z}, zmm18, zmm31
evex_6353:
  {evex} vprorvd zmm17{k2}, zmm18, zmm31
evex_6354:
  {evex} vprorvd zmm17{k2}{z}, zmm18, zmm31
evex_6355:
  {evex} vprorvd zmm17{k3}, zmm18, zmm31
evex_6356:
  {evex} vprorvd zmm17{k3}{z}, zmm18, zmm31
evex_6357:
  {evex} vprorvd zmm17{k4}, zmm18, zmm31
evex_6358:
  {evex} vprorvd zmm17{k4}{z}, zmm18, zmm31
evex_6359:
  {evex} vprorvd zmm17{k5}, zmm18, zmm31
evex_6360:
  {evex} vprorvd zmm17{k5}{z}, zmm18, zmm31
evex_6361:
  {evex} vprorvd zmm17{k6}, zmm18, zmm31
evex_6362:
  {evex} vprorvd zmm17{k6}{z}, zmm18, zmm31
evex_6363:
  {evex} vprorvd zmm17{k7}, zmm18, zmm31
evex_6364:
  {evex} vprorvd zmm17{k7}{z}, zmm18, zmm31
evex_6365:
  {evex} vprorvd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6366:
  {evex} vprorvd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6367:
  {evex} vprorvd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6368:
  {evex} vprorvd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6369:
  {evex} vprorvd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6370:
  {evex} vprorvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6371:
  {evex} vprorvd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6372:
  {evex} vprorvd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6373:
  {evex} vprorvd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6374:
  {evex} vprorvd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6375:
  {evex} vprorvd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6376:
  {evex} vprorvd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6377:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6378:
  {evex} vprorvd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6379:
  {evex} vprorvd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6380:
  {evex} vprorvd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6381:
  {evex} vprorvd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6382:
  {evex} vprorvd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6383:
  {evex} vprorvd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6384:
  {evex} vprorvd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6385:
  {evex} vprorvd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6386:
  {evex} vprorvd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6387:
  {evex} vprorvd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6388:
  {evex} vprorvd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6389:
  {evex} vprorvd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6390:
  {evex} vprorvd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6391:
  {evex} vprorvd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6392:
  {evex} vprorvd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6393:
  {evex} vprorvq xmm17{k1}, xmm18, xmm31
evex_6394:
  {evex} vprorvq xmm17{k1}{z}, xmm18, xmm31
evex_6395:
  {evex} vprorvq xmm17{k2}, xmm18, xmm31
evex_6396:
  {evex} vprorvq xmm17{k2}{z}, xmm18, xmm31
evex_6397:
  {evex} vprorvq xmm17{k3}, xmm18, xmm31
evex_6398:
  {evex} vprorvq xmm17{k3}{z}, xmm18, xmm31
evex_6399:
  {evex} vprorvq xmm17{k4}, xmm18, xmm31
evex_6400:
  {evex} vprorvq xmm17{k4}{z}, xmm18, xmm31
evex_6401:
  {evex} vprorvq xmm17{k5}, xmm18, xmm31
evex_6402:
  {evex} vprorvq xmm17{k5}{z}, xmm18, xmm31
evex_6403:
  {evex} vprorvq xmm17{k6}, xmm18, xmm31
evex_6404:
  {evex} vprorvq xmm17{k6}{z}, xmm18, xmm31
evex_6405:
  {evex} vprorvq xmm17{k7}, xmm18, xmm31
evex_6406:
  {evex} vprorvq xmm17{k7}{z}, xmm18, xmm31
evex_6407:
  {evex} vprorvq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6408:
  {evex} vprorvq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6409:
  {evex} vprorvq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6410:
  {evex} vprorvq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6411:
  {evex} vprorvq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6412:
  {evex} vprorvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6413:
  {evex} vprorvq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6414:
  {evex} vprorvq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6415:
  {evex} vprorvq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6416:
  {evex} vprorvq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6417:
  {evex} vprorvq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6418:
  {evex} vprorvq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6419:
  {evex} vprorvq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6420:
  {evex} vprorvq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6421:
  {evex} vprorvq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6422:
  {evex} vprorvq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6423:
  {evex} vprorvq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6424:
  {evex} vprorvq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6425:
  {evex} vprorvq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6426:
  {evex} vprorvq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6427:
  {evex} vprorvq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6428:
  {evex} vprorvq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6429:
  {evex} vprorvq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6430:
  {evex} vprorvq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6431:
  {evex} vprorvq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6432:
  {evex} vprorvq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6433:
  {evex} vprorvq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6434:
  {evex} vprorvq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6435:
  {evex} vprorvq ymm17{k1}, ymm18, ymm31
evex_6436:
  {evex} vprorvq ymm17{k1}{z}, ymm18, ymm31
evex_6437:
  {evex} vprorvq ymm17{k2}, ymm18, ymm31
evex_6438:
  {evex} vprorvq ymm17{k2}{z}, ymm18, ymm31
evex_6439:
  {evex} vprorvq ymm17{k3}, ymm18, ymm31
evex_6440:
  {evex} vprorvq ymm17{k3}{z}, ymm18, ymm31
evex_6441:
  {evex} vprorvq ymm17{k4}, ymm18, ymm31
evex_6442:
  {evex} vprorvq ymm17{k4}{z}, ymm18, ymm31
evex_6443:
  {evex} vprorvq ymm17{k5}, ymm18, ymm31
evex_6444:
  {evex} vprorvq ymm17{k5}{z}, ymm18, ymm31
evex_6445:
  {evex} vprorvq ymm17{k6}, ymm18, ymm31
evex_6446:
  {evex} vprorvq ymm17{k6}{z}, ymm18, ymm31
evex_6447:
  {evex} vprorvq ymm17{k7}, ymm18, ymm31
evex_6448:
  {evex} vprorvq ymm17{k7}{z}, ymm18, ymm31
evex_6449:
  {evex} vprorvq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6450:
  {evex} vprorvq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6451:
  {evex} vprorvq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6452:
  {evex} vprorvq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6453:
  {evex} vprorvq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6454:
  {evex} vprorvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6455:
  {evex} vprorvq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6456:
  {evex} vprorvq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6457:
  {evex} vprorvq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6458:
  {evex} vprorvq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6459:
  {evex} vprorvq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6460:
  {evex} vprorvq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6461:
  {evex} vprorvq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6462:
  {evex} vprorvq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6463:
  {evex} vprorvq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6464:
  {evex} vprorvq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6465:
  {evex} vprorvq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6466:
  {evex} vprorvq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6467:
  {evex} vprorvq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6468:
  {evex} vprorvq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6469:
  {evex} vprorvq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6470:
  {evex} vprorvq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6471:
  {evex} vprorvq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6472:
  {evex} vprorvq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6473:
  {evex} vprorvq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6474:
  {evex} vprorvq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6475:
  {evex} vprorvq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6476:
  {evex} vprorvq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6477:
  {evex} vprorvq zmm17{k1}, zmm18, zmm31
evex_6478:
  {evex} vprorvq zmm17{k1}{z}, zmm18, zmm31
evex_6479:
  {evex} vprorvq zmm17{k2}, zmm18, zmm31
evex_6480:
  {evex} vprorvq zmm17{k2}{z}, zmm18, zmm31
evex_6481:
  {evex} vprorvq zmm17{k3}, zmm18, zmm31
evex_6482:
  {evex} vprorvq zmm17{k3}{z}, zmm18, zmm31
evex_6483:
  {evex} vprorvq zmm17{k4}, zmm18, zmm31
evex_6484:
  {evex} vprorvq zmm17{k4}{z}, zmm18, zmm31
evex_6485:
  {evex} vprorvq zmm17{k5}, zmm18, zmm31
evex_6486:
  {evex} vprorvq zmm17{k5}{z}, zmm18, zmm31
evex_6487:
  {evex} vprorvq zmm17{k6}, zmm18, zmm31
evex_6488:
  {evex} vprorvq zmm17{k6}{z}, zmm18, zmm31
evex_6489:
  {evex} vprorvq zmm17{k7}, zmm18, zmm31
evex_6490:
  {evex} vprorvq zmm17{k7}{z}, zmm18, zmm31
evex_6491:
  {evex} vprorvq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6492:
  {evex} vprorvq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6493:
  {evex} vprorvq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6494:
  {evex} vprorvq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6495:
  {evex} vprorvq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6496:
  {evex} vprorvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6497:
  {evex} vprorvq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6498:
  {evex} vprorvq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6499:
  {evex} vprorvq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6500:
  {evex} vprorvq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6501:
  {evex} vprorvq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6502:
  {evex} vprorvq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6503:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6504:
  {evex} vprorvq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6505:
  {evex} vprorvq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6506:
  {evex} vprorvq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6507:
  {evex} vprorvq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6508:
  {evex} vprorvq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6509:
  {evex} vprorvq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6510:
  {evex} vprorvq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6511:
  {evex} vprorvq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6512:
  {evex} vprorvq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6513:
  {evex} vprorvq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6514:
  {evex} vprorvq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6515:
  {evex} vprorvq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6516:
  {evex} vprorvq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6517:
  {evex} vprorvq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6518:
  {evex} vprorvq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6519:
  {evex} vpmulld xmm17{k1}, xmm18, xmm31
evex_6520:
  {evex} vpmulld xmm17{k1}{z}, xmm18, xmm31
evex_6521:
  {evex} vpmulld xmm17{k2}, xmm18, xmm31
evex_6522:
  {evex} vpmulld xmm17{k2}{z}, xmm18, xmm31
evex_6523:
  {evex} vpmulld xmm17{k3}, xmm18, xmm31
evex_6524:
  {evex} vpmulld xmm17{k3}{z}, xmm18, xmm31
evex_6525:
  {evex} vpmulld xmm17{k4}, xmm18, xmm31
evex_6526:
  {evex} vpmulld xmm17{k4}{z}, xmm18, xmm31
evex_6527:
  {evex} vpmulld xmm17{k5}, xmm18, xmm31
evex_6528:
  {evex} vpmulld xmm17{k5}{z}, xmm18, xmm31
evex_6529:
  {evex} vpmulld xmm17{k6}, xmm18, xmm31
evex_6530:
  {evex} vpmulld xmm17{k6}{z}, xmm18, xmm31
evex_6531:
  {evex} vpmulld xmm17{k7}, xmm18, xmm31
evex_6532:
  {evex} vpmulld xmm17{k7}{z}, xmm18, xmm31
evex_6533:
  {evex} vpmulld xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6534:
  {evex} vpmulld xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6535:
  {evex} vpmulld xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6536:
  {evex} vpmulld xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6537:
  {evex} vpmulld xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6538:
  {evex} vpmulld xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6539:
  {evex} vpmulld xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6540:
  {evex} vpmulld xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6541:
  {evex} vpmulld xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6542:
  {evex} vpmulld xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6543:
  {evex} vpmulld xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6544:
  {evex} vpmulld xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6545:
  {evex} vpmulld xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6546:
  {evex} vpmulld xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6547:
  {evex} vpmulld xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6548:
  {evex} vpmulld xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6549:
  {evex} vpmulld xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6550:
  {evex} vpmulld xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6551:
  {evex} vpmulld xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6552:
  {evex} vpmulld xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6553:
  {evex} vpmulld xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6554:
  {evex} vpmulld xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6555:
  {evex} vpmulld xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6556:
  {evex} vpmulld xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6557:
  {evex} vpmulld xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6558:
  {evex} vpmulld xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6559:
  {evex} vpmulld xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6560:
  {evex} vpmulld xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_6561:
  {evex} vpmulld ymm17{k1}, ymm18, ymm31
evex_6562:
  {evex} vpmulld ymm17{k1}{z}, ymm18, ymm31
evex_6563:
  {evex} vpmulld ymm17{k2}, ymm18, ymm31
evex_6564:
  {evex} vpmulld ymm17{k2}{z}, ymm18, ymm31
evex_6565:
  {evex} vpmulld ymm17{k3}, ymm18, ymm31
evex_6566:
  {evex} vpmulld ymm17{k3}{z}, ymm18, ymm31
evex_6567:
  {evex} vpmulld ymm17{k4}, ymm18, ymm31
evex_6568:
  {evex} vpmulld ymm17{k4}{z}, ymm18, ymm31
evex_6569:
  {evex} vpmulld ymm17{k5}, ymm18, ymm31
evex_6570:
  {evex} vpmulld ymm17{k5}{z}, ymm18, ymm31
evex_6571:
  {evex} vpmulld ymm17{k6}, ymm18, ymm31
evex_6572:
  {evex} vpmulld ymm17{k6}{z}, ymm18, ymm31
evex_6573:
  {evex} vpmulld ymm17{k7}, ymm18, ymm31
evex_6574:
  {evex} vpmulld ymm17{k7}{z}, ymm18, ymm31
evex_6575:
  {evex} vpmulld ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6576:
  {evex} vpmulld ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6577:
  {evex} vpmulld ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6578:
  {evex} vpmulld ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6579:
  {evex} vpmulld ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6580:
  {evex} vpmulld ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6581:
  {evex} vpmulld ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6582:
  {evex} vpmulld ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6583:
  {evex} vpmulld ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6584:
  {evex} vpmulld ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6585:
  {evex} vpmulld ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6586:
  {evex} vpmulld ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6587:
  {evex} vpmulld ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6588:
  {evex} vpmulld ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6589:
  {evex} vpmulld ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6590:
  {evex} vpmulld ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6591:
  {evex} vpmulld ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6592:
  {evex} vpmulld ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6593:
  {evex} vpmulld ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6594:
  {evex} vpmulld ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6595:
  {evex} vpmulld ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6596:
  {evex} vpmulld ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6597:
  {evex} vpmulld ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6598:
  {evex} vpmulld ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6599:
  {evex} vpmulld ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6600:
  {evex} vpmulld ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6601:
  {evex} vpmulld ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6602:
  {evex} vpmulld ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_6603:
  {evex} vpmulld zmm17{k1}, zmm18, zmm31
evex_6604:
  {evex} vpmulld zmm17{k1}{z}, zmm18, zmm31
evex_6605:
  {evex} vpmulld zmm17{k2}, zmm18, zmm31
evex_6606:
  {evex} vpmulld zmm17{k2}{z}, zmm18, zmm31
evex_6607:
  {evex} vpmulld zmm17{k3}, zmm18, zmm31
evex_6608:
  {evex} vpmulld zmm17{k3}{z}, zmm18, zmm31
evex_6609:
  {evex} vpmulld zmm17{k4}, zmm18, zmm31
evex_6610:
  {evex} vpmulld zmm17{k4}{z}, zmm18, zmm31
evex_6611:
  {evex} vpmulld zmm17{k5}, zmm18, zmm31
evex_6612:
  {evex} vpmulld zmm17{k5}{z}, zmm18, zmm31
evex_6613:
  {evex} vpmulld zmm17{k6}, zmm18, zmm31
evex_6614:
  {evex} vpmulld zmm17{k6}{z}, zmm18, zmm31
evex_6615:
  {evex} vpmulld zmm17{k7}, zmm18, zmm31
evex_6616:
  {evex} vpmulld zmm17{k7}{z}, zmm18, zmm31
evex_6617:
  {evex} vpmulld zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6618:
  {evex} vpmulld zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6619:
  {evex} vpmulld zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6620:
  {evex} vpmulld zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6621:
  {evex} vpmulld zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6622:
  {evex} vpmulld zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6623:
  {evex} vpmulld zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6624:
  {evex} vpmulld zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6625:
  {evex} vpmulld zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6626:
  {evex} vpmulld zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6627:
  {evex} vpmulld zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6628:
  {evex} vpmulld zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6629:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6630:
  {evex} vpmulld zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6631:
  {evex} vpmulld zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6632:
  {evex} vpmulld zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6633:
  {evex} vpmulld zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6634:
  {evex} vpmulld zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6635:
  {evex} vpmulld zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6636:
  {evex} vpmulld zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6637:
  {evex} vpmulld zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6638:
  {evex} vpmulld zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6639:
  {evex} vpmulld zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6640:
  {evex} vpmulld zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6641:
  {evex} vpmulld zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6642:
  {evex} vpmulld zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6643:
  {evex} vpmulld zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6644:
  {evex} vpmulld zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_6645:
  {evex} vpmuldq xmm17{k1}, xmm18, xmm31
evex_6646:
  {evex} vpmuldq xmm17{k1}{z}, xmm18, xmm31
evex_6647:
  {evex} vpmuldq xmm17{k2}, xmm18, xmm31
evex_6648:
  {evex} vpmuldq xmm17{k2}{z}, xmm18, xmm31
evex_6649:
  {evex} vpmuldq xmm17{k3}, xmm18, xmm31
evex_6650:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, xmm31
evex_6651:
  {evex} vpmuldq xmm17{k4}, xmm18, xmm31
evex_6652:
  {evex} vpmuldq xmm17{k4}{z}, xmm18, xmm31
evex_6653:
  {evex} vpmuldq xmm17{k5}, xmm18, xmm31
evex_6654:
  {evex} vpmuldq xmm17{k5}{z}, xmm18, xmm31
evex_6655:
  {evex} vpmuldq xmm17{k6}, xmm18, xmm31
evex_6656:
  {evex} vpmuldq xmm17{k6}{z}, xmm18, xmm31
evex_6657:
  {evex} vpmuldq xmm17{k7}, xmm18, xmm31
evex_6658:
  {evex} vpmuldq xmm17{k7}{z}, xmm18, xmm31
evex_6659:
  {evex} vpmuldq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6660:
  {evex} vpmuldq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6661:
  {evex} vpmuldq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6662:
  {evex} vpmuldq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6663:
  {evex} vpmuldq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6664:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6665:
  {evex} vpmuldq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6666:
  {evex} vpmuldq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6667:
  {evex} vpmuldq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6668:
  {evex} vpmuldq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6669:
  {evex} vpmuldq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6670:
  {evex} vpmuldq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6671:
  {evex} vpmuldq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6672:
  {evex} vpmuldq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6673:
  {evex} vpmuldq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6674:
  {evex} vpmuldq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6675:
  {evex} vpmuldq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6676:
  {evex} vpmuldq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6677:
  {evex} vpmuldq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6678:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6679:
  {evex} vpmuldq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6680:
  {evex} vpmuldq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6681:
  {evex} vpmuldq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6682:
  {evex} vpmuldq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6683:
  {evex} vpmuldq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6684:
  {evex} vpmuldq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6685:
  {evex} vpmuldq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6686:
  {evex} vpmuldq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6687:
  {evex} vpmuldq ymm17{k1}, ymm18, ymm31
evex_6688:
  {evex} vpmuldq ymm17{k1}{z}, ymm18, ymm31
evex_6689:
  {evex} vpmuldq ymm17{k2}, ymm18, ymm31
evex_6690:
  {evex} vpmuldq ymm17{k2}{z}, ymm18, ymm31
evex_6691:
  {evex} vpmuldq ymm17{k3}, ymm18, ymm31
evex_6692:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, ymm31
evex_6693:
  {evex} vpmuldq ymm17{k4}, ymm18, ymm31
evex_6694:
  {evex} vpmuldq ymm17{k4}{z}, ymm18, ymm31
evex_6695:
  {evex} vpmuldq ymm17{k5}, ymm18, ymm31
evex_6696:
  {evex} vpmuldq ymm17{k5}{z}, ymm18, ymm31
evex_6697:
  {evex} vpmuldq ymm17{k6}, ymm18, ymm31
evex_6698:
  {evex} vpmuldq ymm17{k6}{z}, ymm18, ymm31
evex_6699:
  {evex} vpmuldq ymm17{k7}, ymm18, ymm31
evex_6700:
  {evex} vpmuldq ymm17{k7}{z}, ymm18, ymm31
evex_6701:
  {evex} vpmuldq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6702:
  {evex} vpmuldq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6703:
  {evex} vpmuldq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6704:
  {evex} vpmuldq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6705:
  {evex} vpmuldq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6706:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6707:
  {evex} vpmuldq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6708:
  {evex} vpmuldq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6709:
  {evex} vpmuldq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6710:
  {evex} vpmuldq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6711:
  {evex} vpmuldq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6712:
  {evex} vpmuldq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6713:
  {evex} vpmuldq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6714:
  {evex} vpmuldq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6715:
  {evex} vpmuldq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6716:
  {evex} vpmuldq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6717:
  {evex} vpmuldq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6718:
  {evex} vpmuldq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6719:
  {evex} vpmuldq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6720:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6721:
  {evex} vpmuldq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6722:
  {evex} vpmuldq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6723:
  {evex} vpmuldq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6724:
  {evex} vpmuldq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6725:
  {evex} vpmuldq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6726:
  {evex} vpmuldq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6727:
  {evex} vpmuldq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6728:
  {evex} vpmuldq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6729:
  {evex} vpmuldq zmm17{k1}, zmm18, zmm31
evex_6730:
  {evex} vpmuldq zmm17{k1}{z}, zmm18, zmm31
evex_6731:
  {evex} vpmuldq zmm17{k2}, zmm18, zmm31
evex_6732:
  {evex} vpmuldq zmm17{k2}{z}, zmm18, zmm31
evex_6733:
  {evex} vpmuldq zmm17{k3}, zmm18, zmm31
evex_6734:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, zmm31
evex_6735:
  {evex} vpmuldq zmm17{k4}, zmm18, zmm31
evex_6736:
  {evex} vpmuldq zmm17{k4}{z}, zmm18, zmm31
evex_6737:
  {evex} vpmuldq zmm17{k5}, zmm18, zmm31
evex_6738:
  {evex} vpmuldq zmm17{k5}{z}, zmm18, zmm31
evex_6739:
  {evex} vpmuldq zmm17{k6}, zmm18, zmm31
evex_6740:
  {evex} vpmuldq zmm17{k6}{z}, zmm18, zmm31
evex_6741:
  {evex} vpmuldq zmm17{k7}, zmm18, zmm31
evex_6742:
  {evex} vpmuldq zmm17{k7}{z}, zmm18, zmm31
evex_6743:
  {evex} vpmuldq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6744:
  {evex} vpmuldq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6745:
  {evex} vpmuldq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6746:
  {evex} vpmuldq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6747:
  {evex} vpmuldq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6748:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6749:
  {evex} vpmuldq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6750:
  {evex} vpmuldq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6751:
  {evex} vpmuldq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6752:
  {evex} vpmuldq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6753:
  {evex} vpmuldq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6754:
  {evex} vpmuldq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6755:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6756:
  {evex} vpmuldq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6757:
  {evex} vpmuldq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6758:
  {evex} vpmuldq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6759:
  {evex} vpmuldq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6760:
  {evex} vpmuldq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6761:
  {evex} vpmuldq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6762:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6763:
  {evex} vpmuldq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6764:
  {evex} vpmuldq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6765:
  {evex} vpmuldq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6766:
  {evex} vpmuldq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6767:
  {evex} vpmuldq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6768:
  {evex} vpmuldq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6769:
  {evex} vpmuldq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6770:
  {evex} vpmuldq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6771:
  {evex} vpmuludq xmm17{k1}, xmm18, xmm31
evex_6772:
  {evex} vpmuludq xmm17{k1}{z}, xmm18, xmm31
evex_6773:
  {evex} vpmuludq xmm17{k2}, xmm18, xmm31
evex_6774:
  {evex} vpmuludq xmm17{k2}{z}, xmm18, xmm31
evex_6775:
  {evex} vpmuludq xmm17{k3}, xmm18, xmm31
evex_6776:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, xmm31
evex_6777:
  {evex} vpmuludq xmm17{k4}, xmm18, xmm31
evex_6778:
  {evex} vpmuludq xmm17{k4}{z}, xmm18, xmm31
evex_6779:
  {evex} vpmuludq xmm17{k5}, xmm18, xmm31
evex_6780:
  {evex} vpmuludq xmm17{k5}{z}, xmm18, xmm31
evex_6781:
  {evex} vpmuludq xmm17{k6}, xmm18, xmm31
evex_6782:
  {evex} vpmuludq xmm17{k6}{z}, xmm18, xmm31
evex_6783:
  {evex} vpmuludq xmm17{k7}, xmm18, xmm31
evex_6784:
  {evex} vpmuludq xmm17{k7}{z}, xmm18, xmm31
evex_6785:
  {evex} vpmuludq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6786:
  {evex} vpmuludq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6787:
  {evex} vpmuludq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6788:
  {evex} vpmuludq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6789:
  {evex} vpmuludq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6790:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6791:
  {evex} vpmuludq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6792:
  {evex} vpmuludq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6793:
  {evex} vpmuludq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6794:
  {evex} vpmuludq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6795:
  {evex} vpmuludq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6796:
  {evex} vpmuludq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6797:
  {evex} vpmuludq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6798:
  {evex} vpmuludq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_6799:
  {evex} vpmuludq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6800:
  {evex} vpmuludq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6801:
  {evex} vpmuludq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6802:
  {evex} vpmuludq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6803:
  {evex} vpmuludq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6804:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6805:
  {evex} vpmuludq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6806:
  {evex} vpmuludq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6807:
  {evex} vpmuludq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6808:
  {evex} vpmuludq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6809:
  {evex} vpmuludq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6810:
  {evex} vpmuludq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6811:
  {evex} vpmuludq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6812:
  {evex} vpmuludq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_6813:
  {evex} vpmuludq ymm17{k1}, ymm18, ymm31
evex_6814:
  {evex} vpmuludq ymm17{k1}{z}, ymm18, ymm31
evex_6815:
  {evex} vpmuludq ymm17{k2}, ymm18, ymm31
evex_6816:
  {evex} vpmuludq ymm17{k2}{z}, ymm18, ymm31
evex_6817:
  {evex} vpmuludq ymm17{k3}, ymm18, ymm31
evex_6818:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, ymm31
evex_6819:
  {evex} vpmuludq ymm17{k4}, ymm18, ymm31
evex_6820:
  {evex} vpmuludq ymm17{k4}{z}, ymm18, ymm31
evex_6821:
  {evex} vpmuludq ymm17{k5}, ymm18, ymm31
evex_6822:
  {evex} vpmuludq ymm17{k5}{z}, ymm18, ymm31
evex_6823:
  {evex} vpmuludq ymm17{k6}, ymm18, ymm31
evex_6824:
  {evex} vpmuludq ymm17{k6}{z}, ymm18, ymm31
evex_6825:
  {evex} vpmuludq ymm17{k7}, ymm18, ymm31
evex_6826:
  {evex} vpmuludq ymm17{k7}{z}, ymm18, ymm31
evex_6827:
  {evex} vpmuludq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6828:
  {evex} vpmuludq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6829:
  {evex} vpmuludq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6830:
  {evex} vpmuludq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6831:
  {evex} vpmuludq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6832:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6833:
  {evex} vpmuludq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6834:
  {evex} vpmuludq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6835:
  {evex} vpmuludq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6836:
  {evex} vpmuludq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6837:
  {evex} vpmuludq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6838:
  {evex} vpmuludq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6839:
  {evex} vpmuludq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6840:
  {evex} vpmuludq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_6841:
  {evex} vpmuludq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6842:
  {evex} vpmuludq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6843:
  {evex} vpmuludq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6844:
  {evex} vpmuludq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6845:
  {evex} vpmuludq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6846:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6847:
  {evex} vpmuludq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6848:
  {evex} vpmuludq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6849:
  {evex} vpmuludq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6850:
  {evex} vpmuludq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6851:
  {evex} vpmuludq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6852:
  {evex} vpmuludq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6853:
  {evex} vpmuludq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6854:
  {evex} vpmuludq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_6855:
  {evex} vpmuludq zmm17{k1}, zmm18, zmm31
evex_6856:
  {evex} vpmuludq zmm17{k1}{z}, zmm18, zmm31
evex_6857:
  {evex} vpmuludq zmm17{k2}, zmm18, zmm31
evex_6858:
  {evex} vpmuludq zmm17{k2}{z}, zmm18, zmm31
evex_6859:
  {evex} vpmuludq zmm17{k3}, zmm18, zmm31
evex_6860:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, zmm31
evex_6861:
  {evex} vpmuludq zmm17{k4}, zmm18, zmm31
evex_6862:
  {evex} vpmuludq zmm17{k4}{z}, zmm18, zmm31
evex_6863:
  {evex} vpmuludq zmm17{k5}, zmm18, zmm31
evex_6864:
  {evex} vpmuludq zmm17{k5}{z}, zmm18, zmm31
evex_6865:
  {evex} vpmuludq zmm17{k6}, zmm18, zmm31
evex_6866:
  {evex} vpmuludq zmm17{k6}{z}, zmm18, zmm31
evex_6867:
  {evex} vpmuludq zmm17{k7}, zmm18, zmm31
evex_6868:
  {evex} vpmuludq zmm17{k7}{z}, zmm18, zmm31
evex_6869:
  {evex} vpmuludq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6870:
  {evex} vpmuludq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6871:
  {evex} vpmuludq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6872:
  {evex} vpmuludq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6873:
  {evex} vpmuludq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6874:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6875:
  {evex} vpmuludq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6876:
  {evex} vpmuludq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6877:
  {evex} vpmuludq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6878:
  {evex} vpmuludq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6879:
  {evex} vpmuludq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6880:
  {evex} vpmuludq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6881:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6882:
  {evex} vpmuludq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_6883:
  {evex} vpmuludq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6884:
  {evex} vpmuludq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6885:
  {evex} vpmuludq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6886:
  {evex} vpmuludq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6887:
  {evex} vpmuludq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6888:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6889:
  {evex} vpmuludq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6890:
  {evex} vpmuludq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6891:
  {evex} vpmuludq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6892:
  {evex} vpmuludq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6893:
  {evex} vpmuludq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6894:
  {evex} vpmuludq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6895:
  {evex} vpmuludq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6896:
  {evex} vpmuludq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_6897:
  {evex} vpandd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_6898:
  {evex} vpandd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_6899:
  {evex} vpandd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_6900:
  {evex} vpandd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_6901:
  {evex} vpandd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_6902:
  {evex} vpandd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_6903:
  {evex} vpandd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_6904:
  {evex} vpandd xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_6905:
  {evex} vpandd xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_6906:
  {evex} vpandd xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_6907:
  {evex} vpandd xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_6908:
  {evex} vpandd xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_6909:
  {evex} vpandd xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_6910:
  {evex} vpandd xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_6911:
  {evex} vpandd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_6912:
  {evex} vpandd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_6913:
  {evex} vpandd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_6914:
  {evex} vpandd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_6915:
  {evex} vpandd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_6916:
  {evex} vpandd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_6917:
  {evex} vpandd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_6918:
  {evex} vpandd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_6919:
  {evex} vpandd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_6920:
  {evex} vpandd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_6921:
  {evex} vpandd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_6922:
  {evex} vpandd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_6923:
  {evex} vpandd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_6924:
  {evex} vpandd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_6925:
  {evex} vpandd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_6926:
  {evex} vpandd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_6927:
  {evex} vpandd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_6928:
  {evex} vpandd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_6929:
  {evex} vpandd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_6930:
  {evex} vpandd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_6931:
  {evex} vpandd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_6932:
  {evex} vpandd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_6933:
  {evex} vpandd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_6934:
  {evex} vpandd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_6935:
  {evex} vpandd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_6936:
  {evex} vpandd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_6937:
  {evex} vpandd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_6938:
  {evex} vpandd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_6939:
  {evex} vpandq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_6940:
  {evex} vpandq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_6941:
  {evex} vpandq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_6942:
  {evex} vpandq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_6943:
  {evex} vpandq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_6944:
  {evex} vpandq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_6945:
  {evex} vpandq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_6946:
  {evex} vpandq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_6947:
  {evex} vpandq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_6948:
  {evex} vpandq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_6949:
  {evex} vpandq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_6950:
  {evex} vpandq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_6951:
  {evex} vpandq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_6952:
  {evex} vpandq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_6953:
  {evex} vpandq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_6954:
  {evex} vpandq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_6955:
  {evex} vpandq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_6956:
  {evex} vpandq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_6957:
  {evex} vpandq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_6958:
  {evex} vpandq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_6959:
  {evex} vpandq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_6960:
  {evex} vpandq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_6961:
  {evex} vpandq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_6962:
  {evex} vpandq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_6963:
  {evex} vpandq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_6964:
  {evex} vpandq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_6965:
  {evex} vpandq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_6966:
  {evex} vpandq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_6967:
  {evex} vpandq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_6968:
  {evex} vpandq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_6969:
  {evex} vpandq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_6970:
  {evex} vpandq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_6971:
  {evex} vpandq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_6972:
  {evex} vpandq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_6973:
  {evex} vpandq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_6974:
  {evex} vpandq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_6975:
  {evex} vpandq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_6976:
  {evex} vpandq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_6977:
  {evex} vpandq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_6978:
  {evex} vpandq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_6979:
  {evex} vpandq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_6980:
  {evex} vpandq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_6981:
  {evex} vpandnd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_6982:
  {evex} vpandnd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_6983:
  {evex} vpandnd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_6984:
  {evex} vpandnd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_6985:
  {evex} vpandnd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_6986:
  {evex} vpandnd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_6987:
  {evex} vpandnd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_6988:
  {evex} vpandnd xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_6989:
  {evex} vpandnd xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_6990:
  {evex} vpandnd xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_6991:
  {evex} vpandnd xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_6992:
  {evex} vpandnd xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_6993:
  {evex} vpandnd xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_6994:
  {evex} vpandnd xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_6995:
  {evex} vpandnd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_6996:
  {evex} vpandnd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_6997:
  {evex} vpandnd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_6998:
  {evex} vpandnd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_6999:
  {evex} vpandnd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7000:
  {evex} vpandnd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7001:
  {evex} vpandnd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7002:
  {evex} vpandnd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7003:
  {evex} vpandnd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7004:
  {evex} vpandnd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7005:
  {evex} vpandnd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7006:
  {evex} vpandnd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7007:
  {evex} vpandnd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7008:
  {evex} vpandnd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7009:
  {evex} vpandnd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7010:
  {evex} vpandnd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7011:
  {evex} vpandnd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7012:
  {evex} vpandnd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7013:
  {evex} vpandnd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7014:
  {evex} vpandnd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7015:
  {evex} vpandnd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7016:
  {evex} vpandnd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7017:
  {evex} vpandnd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7018:
  {evex} vpandnd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7019:
  {evex} vpandnd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7020:
  {evex} vpandnd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7021:
  {evex} vpandnd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7022:
  {evex} vpandnd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7023:
  {evex} vpandnq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7024:
  {evex} vpandnq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7025:
  {evex} vpandnq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7026:
  {evex} vpandnq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7027:
  {evex} vpandnq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7028:
  {evex} vpandnq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7029:
  {evex} vpandnq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7030:
  {evex} vpandnq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7031:
  {evex} vpandnq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7032:
  {evex} vpandnq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7033:
  {evex} vpandnq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7034:
  {evex} vpandnq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7035:
  {evex} vpandnq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7036:
  {evex} vpandnq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7037:
  {evex} vpandnq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7038:
  {evex} vpandnq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7039:
  {evex} vpandnq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7040:
  {evex} vpandnq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7041:
  {evex} vpandnq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7042:
  {evex} vpandnq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7043:
  {evex} vpandnq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7044:
  {evex} vpandnq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7045:
  {evex} vpandnq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7046:
  {evex} vpandnq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7047:
  {evex} vpandnq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7048:
  {evex} vpandnq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7049:
  {evex} vpandnq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7050:
  {evex} vpandnq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7051:
  {evex} vpandnq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7052:
  {evex} vpandnq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7053:
  {evex} vpandnq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7054:
  {evex} vpandnq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7055:
  {evex} vpandnq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7056:
  {evex} vpandnq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7057:
  {evex} vpandnq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7058:
  {evex} vpandnq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7059:
  {evex} vpandnq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7060:
  {evex} vpandnq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7061:
  {evex} vpandnq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7062:
  {evex} vpandnq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7063:
  {evex} vpandnq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7064:
  {evex} vpandnq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7065:
  {evex} vpord xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7066:
  {evex} vpord xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7067:
  {evex} vpord xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7068:
  {evex} vpord xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7069:
  {evex} vpord xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7070:
  {evex} vpord xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7071:
  {evex} vpord xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7072:
  {evex} vpord xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7073:
  {evex} vpord xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7074:
  {evex} vpord xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7075:
  {evex} vpord xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7076:
  {evex} vpord xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7077:
  {evex} vpord xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7078:
  {evex} vpord xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7079:
  {evex} vpord ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7080:
  {evex} vpord ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7081:
  {evex} vpord ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7082:
  {evex} vpord ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7083:
  {evex} vpord ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7084:
  {evex} vpord ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7085:
  {evex} vpord ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7086:
  {evex} vpord ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7087:
  {evex} vpord ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7088:
  {evex} vpord ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7089:
  {evex} vpord ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7090:
  {evex} vpord ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7091:
  {evex} vpord ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7092:
  {evex} vpord ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7093:
  {evex} vpord zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7094:
  {evex} vpord zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7095:
  {evex} vpord zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7096:
  {evex} vpord zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7097:
  {evex} vpord zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7098:
  {evex} vpord zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7099:
  {evex} vpord zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7100:
  {evex} vpord zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7101:
  {evex} vpord zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7102:
  {evex} vpord zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7103:
  {evex} vpord zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7104:
  {evex} vpord zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7105:
  {evex} vpord zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7106:
  {evex} vpord zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7107:
  {evex} vporq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7108:
  {evex} vporq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7109:
  {evex} vporq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7110:
  {evex} vporq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7111:
  {evex} vporq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7112:
  {evex} vporq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7113:
  {evex} vporq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7114:
  {evex} vporq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7115:
  {evex} vporq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7116:
  {evex} vporq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7117:
  {evex} vporq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7118:
  {evex} vporq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7119:
  {evex} vporq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7120:
  {evex} vporq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7121:
  {evex} vporq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7122:
  {evex} vporq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7123:
  {evex} vporq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7124:
  {evex} vporq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7125:
  {evex} vporq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7126:
  {evex} vporq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7127:
  {evex} vporq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7128:
  {evex} vporq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7129:
  {evex} vporq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7130:
  {evex} vporq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7131:
  {evex} vporq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7132:
  {evex} vporq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7133:
  {evex} vporq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7134:
  {evex} vporq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7135:
  {evex} vporq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7136:
  {evex} vporq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7137:
  {evex} vporq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7138:
  {evex} vporq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7139:
  {evex} vporq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7140:
  {evex} vporq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7141:
  {evex} vporq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7142:
  {evex} vporq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7143:
  {evex} vporq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7144:
  {evex} vporq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7145:
  {evex} vporq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7146:
  {evex} vporq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7147:
  {evex} vporq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7148:
  {evex} vporq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7149:
  {evex} vpminsd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7150:
  {evex} vpminsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7151:
  {evex} vpminsd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7152:
  {evex} vpminsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7153:
  {evex} vpminsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7154:
  {evex} vpminsd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7155:
  {evex} vpminsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7156:
  {evex} vpminsd xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7157:
  {evex} vpminsd xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7158:
  {evex} vpminsd xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7159:
  {evex} vpminsd xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7160:
  {evex} vpminsd xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7161:
  {evex} vpminsd xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7162:
  {evex} vpminsd xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7163:
  {evex} vpminsd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7164:
  {evex} vpminsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7165:
  {evex} vpminsd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7166:
  {evex} vpminsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7167:
  {evex} vpminsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7168:
  {evex} vpminsd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7169:
  {evex} vpminsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7170:
  {evex} vpminsd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7171:
  {evex} vpminsd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7172:
  {evex} vpminsd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7173:
  {evex} vpminsd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7174:
  {evex} vpminsd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7175:
  {evex} vpminsd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7176:
  {evex} vpminsd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7177:
  {evex} vpminsd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7178:
  {evex} vpminsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7179:
  {evex} vpminsd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7180:
  {evex} vpminsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7181:
  {evex} vpminsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7182:
  {evex} vpminsd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7183:
  {evex} vpminsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7184:
  {evex} vpminsd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7185:
  {evex} vpminsd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7186:
  {evex} vpminsd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7187:
  {evex} vpminsd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7188:
  {evex} vpminsd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7189:
  {evex} vpminsd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7190:
  {evex} vpminsd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7191:
  {evex} vpminsq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7192:
  {evex} vpminsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7193:
  {evex} vpminsq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7194:
  {evex} vpminsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7195:
  {evex} vpminsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7196:
  {evex} vpminsq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7197:
  {evex} vpminsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7198:
  {evex} vpminsq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7199:
  {evex} vpminsq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7200:
  {evex} vpminsq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7201:
  {evex} vpminsq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7202:
  {evex} vpminsq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7203:
  {evex} vpminsq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7204:
  {evex} vpminsq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7205:
  {evex} vpminsq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7206:
  {evex} vpminsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7207:
  {evex} vpminsq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7208:
  {evex} vpminsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7209:
  {evex} vpminsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7210:
  {evex} vpminsq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7211:
  {evex} vpminsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7212:
  {evex} vpminsq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7213:
  {evex} vpminsq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7214:
  {evex} vpminsq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7215:
  {evex} vpminsq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7216:
  {evex} vpminsq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7217:
  {evex} vpminsq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7218:
  {evex} vpminsq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7219:
  {evex} vpminsq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7220:
  {evex} vpminsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7221:
  {evex} vpminsq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7222:
  {evex} vpminsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7223:
  {evex} vpminsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7224:
  {evex} vpminsq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7225:
  {evex} vpminsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7226:
  {evex} vpminsq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7227:
  {evex} vpminsq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7228:
  {evex} vpminsq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7229:
  {evex} vpminsq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7230:
  {evex} vpminsq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7231:
  {evex} vpminsq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7232:
  {evex} vpminsq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7233:
  {evex} vpminud xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7234:
  {evex} vpminud xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7235:
  {evex} vpminud xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7236:
  {evex} vpminud xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7237:
  {evex} vpminud xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7238:
  {evex} vpminud xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7239:
  {evex} vpminud xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7240:
  {evex} vpminud xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7241:
  {evex} vpminud xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7242:
  {evex} vpminud xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7243:
  {evex} vpminud xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7244:
  {evex} vpminud xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7245:
  {evex} vpminud xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7246:
  {evex} vpminud xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7247:
  {evex} vpminud ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7248:
  {evex} vpminud ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7249:
  {evex} vpminud ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7250:
  {evex} vpminud ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7251:
  {evex} vpminud ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7252:
  {evex} vpminud ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7253:
  {evex} vpminud ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7254:
  {evex} vpminud ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7255:
  {evex} vpminud ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7256:
  {evex} vpminud ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7257:
  {evex} vpminud ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7258:
  {evex} vpminud ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7259:
  {evex} vpminud ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7260:
  {evex} vpminud ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7261:
  {evex} vpminud zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7262:
  {evex} vpminud zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7263:
  {evex} vpminud zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7264:
  {evex} vpminud zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7265:
  {evex} vpminud zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7266:
  {evex} vpminud zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7267:
  {evex} vpminud zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7268:
  {evex} vpminud zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7269:
  {evex} vpminud zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7270:
  {evex} vpminud zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7271:
  {evex} vpminud zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7272:
  {evex} vpminud zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7273:
  {evex} vpminud zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7274:
  {evex} vpminud zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7275:
  {evex} vpminuq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7276:
  {evex} vpminuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7277:
  {evex} vpminuq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7278:
  {evex} vpminuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7279:
  {evex} vpminuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7280:
  {evex} vpminuq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7281:
  {evex} vpminuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7282:
  {evex} vpminuq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7283:
  {evex} vpminuq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7284:
  {evex} vpminuq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7285:
  {evex} vpminuq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7286:
  {evex} vpminuq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7287:
  {evex} vpminuq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7288:
  {evex} vpminuq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7289:
  {evex} vpminuq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7290:
  {evex} vpminuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7291:
  {evex} vpminuq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7292:
  {evex} vpminuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7293:
  {evex} vpminuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7294:
  {evex} vpminuq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7295:
  {evex} vpminuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7296:
  {evex} vpminuq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7297:
  {evex} vpminuq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7298:
  {evex} vpminuq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7299:
  {evex} vpminuq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7300:
  {evex} vpminuq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7301:
  {evex} vpminuq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7302:
  {evex} vpminuq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7303:
  {evex} vpminuq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7304:
  {evex} vpminuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7305:
  {evex} vpminuq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7306:
  {evex} vpminuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7307:
  {evex} vpminuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7308:
  {evex} vpminuq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7309:
  {evex} vpminuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7310:
  {evex} vpminuq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7311:
  {evex} vpminuq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7312:
  {evex} vpminuq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7313:
  {evex} vpminuq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7314:
  {evex} vpminuq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7315:
  {evex} vpminuq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7316:
  {evex} vpminuq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7317:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7318:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7319:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7320:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7321:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7322:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7323:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7324:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7325:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7326:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7327:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7328:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7329:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7330:
  {evex} vpmaxsd xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7331:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7332:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7333:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7334:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7335:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7336:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7337:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7338:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7339:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7340:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7341:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7342:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7343:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7344:
  {evex} vpmaxsd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7345:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7346:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7347:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7348:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7349:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7350:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7351:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7352:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7353:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7354:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7355:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7356:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7357:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7358:
  {evex} vpmaxsd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7359:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7360:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7361:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7362:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7363:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7364:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7365:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7366:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7367:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7368:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7369:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7370:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7371:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7372:
  {evex} vpmaxsq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7373:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7374:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7375:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7376:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7377:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7378:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7379:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7380:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7381:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7382:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7383:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7384:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7385:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7386:
  {evex} vpmaxsq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7387:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7388:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7389:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7390:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7391:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7392:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7393:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7394:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7395:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7396:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7397:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7398:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7399:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7400:
  {evex} vpmaxsq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7401:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7402:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7403:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7404:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7405:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7406:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7407:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7408:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7409:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7410:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7411:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7412:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7413:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7414:
  {evex} vpmaxud xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7415:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7416:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7417:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7418:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7419:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7420:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7421:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7422:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7423:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7424:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7425:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7426:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7427:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7428:
  {evex} vpmaxud ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7429:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7430:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7431:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7432:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7433:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7434:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7435:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7436:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7437:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7438:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7439:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7440:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7441:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7442:
  {evex} vpmaxud zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7443:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7444:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7445:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7446:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7447:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7448:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7449:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7450:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7451:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7452:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7453:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7454:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7455:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7456:
  {evex} vpmaxuq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7457:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7458:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7459:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7460:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7461:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7462:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7463:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7464:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7465:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7466:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7467:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7468:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7469:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7470:
  {evex} vpmaxuq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7471:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7472:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7473:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7474:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7475:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7476:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7477:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7478:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7479:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7480:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7481:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7482:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7483:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7484:
  {evex} vpmaxuq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7485:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7486:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7487:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7488:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7489:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7490:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7491:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7492:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7493:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7494:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7495:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7496:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7497:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7498:
  {evex} vpsllvd xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7499:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7500:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7501:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7502:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7503:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7504:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7505:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7506:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7507:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7508:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7509:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7510:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7511:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7512:
  {evex} vpsllvd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7513:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7514:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7515:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7516:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7517:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7518:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7519:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7520:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7521:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7522:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7523:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7524:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7525:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7526:
  {evex} vpsllvd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7527:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7528:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7529:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7530:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7531:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7532:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7533:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7534:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7535:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7536:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7537:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7538:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7539:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7540:
  {evex} vpsllvq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7541:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7542:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7543:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7544:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7545:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7546:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7547:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7548:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7549:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7550:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7551:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7552:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7553:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7554:
  {evex} vpsllvq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7555:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7556:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7557:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7558:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7559:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7560:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7561:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7562:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7563:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7564:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7565:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7566:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7567:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7568:
  {evex} vpsllvq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7569:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7570:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7571:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7572:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7573:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7574:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7575:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7576:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7577:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7578:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7579:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7580:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7581:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7582:
  {evex} vpsrlvd xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7583:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7584:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7585:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7586:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7587:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7588:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7589:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7590:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7591:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7592:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7593:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7594:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7595:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7596:
  {evex} vpsrlvd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7597:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7598:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7599:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7600:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7601:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7602:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7603:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7604:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7605:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7606:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7607:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7608:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7609:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7610:
  {evex} vpsrlvd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7611:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7612:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7613:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7614:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7615:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7616:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7617:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7618:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7619:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7620:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7621:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7622:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7623:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7624:
  {evex} vpsrlvq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7625:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7626:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7627:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7628:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7629:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7630:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7631:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7632:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7633:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7634:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7635:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7636:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7637:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7638:
  {evex} vpsrlvq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7639:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7640:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7641:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7642:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7643:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7644:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7645:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7646:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7647:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7648:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7649:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7650:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7651:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7652:
  {evex} vpsrlvq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7653:
  {evex} vpsravd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7654:
  {evex} vpsravd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7655:
  {evex} vpsravd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7656:
  {evex} vpsravd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7657:
  {evex} vpsravd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7658:
  {evex} vpsravd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7659:
  {evex} vpsravd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7660:
  {evex} vpsravd xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7661:
  {evex} vpsravd xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7662:
  {evex} vpsravd xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7663:
  {evex} vpsravd xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7664:
  {evex} vpsravd xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7665:
  {evex} vpsravd xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7666:
  {evex} vpsravd xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7667:
  {evex} vpsravd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7668:
  {evex} vpsravd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7669:
  {evex} vpsravd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7670:
  {evex} vpsravd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7671:
  {evex} vpsravd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7672:
  {evex} vpsravd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7673:
  {evex} vpsravd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7674:
  {evex} vpsravd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7675:
  {evex} vpsravd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7676:
  {evex} vpsravd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7677:
  {evex} vpsravd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7678:
  {evex} vpsravd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7679:
  {evex} vpsravd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7680:
  {evex} vpsravd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7681:
  {evex} vpsravd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7682:
  {evex} vpsravd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7683:
  {evex} vpsravd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7684:
  {evex} vpsravd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7685:
  {evex} vpsravd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7686:
  {evex} vpsravd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7687:
  {evex} vpsravd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7688:
  {evex} vpsravd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7689:
  {evex} vpsravd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7690:
  {evex} vpsravd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7691:
  {evex} vpsravd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7692:
  {evex} vpsravd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7693:
  {evex} vpsravd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7694:
  {evex} vpsravd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7695:
  {evex} vpsravq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7696:
  {evex} vpsravq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7697:
  {evex} vpsravq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7698:
  {evex} vpsravq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7699:
  {evex} vpsravq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7700:
  {evex} vpsravq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7701:
  {evex} vpsravq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7702:
  {evex} vpsravq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7703:
  {evex} vpsravq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7704:
  {evex} vpsravq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7705:
  {evex} vpsravq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7706:
  {evex} vpsravq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7707:
  {evex} vpsravq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7708:
  {evex} vpsravq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7709:
  {evex} vpsravq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7710:
  {evex} vpsravq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7711:
  {evex} vpsravq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7712:
  {evex} vpsravq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7713:
  {evex} vpsravq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7714:
  {evex} vpsravq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7715:
  {evex} vpsravq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7716:
  {evex} vpsravq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7717:
  {evex} vpsravq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7718:
  {evex} vpsravq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7719:
  {evex} vpsravq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7720:
  {evex} vpsravq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7721:
  {evex} vpsravq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7722:
  {evex} vpsravq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7723:
  {evex} vpsravq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7724:
  {evex} vpsravq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7725:
  {evex} vpsravq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7726:
  {evex} vpsravq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7727:
  {evex} vpsravq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7728:
  {evex} vpsravq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7729:
  {evex} vpsravq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7730:
  {evex} vpsravq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7731:
  {evex} vpsravq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7732:
  {evex} vpsravq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7733:
  {evex} vpsravq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7734:
  {evex} vpsravq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7735:
  {evex} vpsravq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7736:
  {evex} vpsravq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7737:
  {evex} vprolvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7738:
  {evex} vprolvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7739:
  {evex} vprolvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7740:
  {evex} vprolvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7741:
  {evex} vprolvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7742:
  {evex} vprolvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7743:
  {evex} vprolvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7744:
  {evex} vprolvd xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7745:
  {evex} vprolvd xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7746:
  {evex} vprolvd xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7747:
  {evex} vprolvd xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7748:
  {evex} vprolvd xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7749:
  {evex} vprolvd xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7750:
  {evex} vprolvd xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7751:
  {evex} vprolvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7752:
  {evex} vprolvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7753:
  {evex} vprolvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7754:
  {evex} vprolvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7755:
  {evex} vprolvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7756:
  {evex} vprolvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7757:
  {evex} vprolvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7758:
  {evex} vprolvd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7759:
  {evex} vprolvd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7760:
  {evex} vprolvd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7761:
  {evex} vprolvd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7762:
  {evex} vprolvd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7763:
  {evex} vprolvd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7764:
  {evex} vprolvd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7765:
  {evex} vprolvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7766:
  {evex} vprolvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7767:
  {evex} vprolvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7768:
  {evex} vprolvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7769:
  {evex} vprolvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7770:
  {evex} vprolvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7771:
  {evex} vprolvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7772:
  {evex} vprolvd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7773:
  {evex} vprolvd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7774:
  {evex} vprolvd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7775:
  {evex} vprolvd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7776:
  {evex} vprolvd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7777:
  {evex} vprolvd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7778:
  {evex} vprolvd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7779:
  {evex} vprolvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7780:
  {evex} vprolvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7781:
  {evex} vprolvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7782:
  {evex} vprolvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7783:
  {evex} vprolvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7784:
  {evex} vprolvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7785:
  {evex} vprolvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7786:
  {evex} vprolvq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7787:
  {evex} vprolvq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7788:
  {evex} vprolvq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7789:
  {evex} vprolvq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7790:
  {evex} vprolvq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7791:
  {evex} vprolvq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7792:
  {evex} vprolvq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7793:
  {evex} vprolvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7794:
  {evex} vprolvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7795:
  {evex} vprolvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7796:
  {evex} vprolvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7797:
  {evex} vprolvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7798:
  {evex} vprolvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7799:
  {evex} vprolvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7800:
  {evex} vprolvq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7801:
  {evex} vprolvq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7802:
  {evex} vprolvq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7803:
  {evex} vprolvq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7804:
  {evex} vprolvq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7805:
  {evex} vprolvq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7806:
  {evex} vprolvq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7807:
  {evex} vprolvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7808:
  {evex} vprolvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7809:
  {evex} vprolvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7810:
  {evex} vprolvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7811:
  {evex} vprolvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7812:
  {evex} vprolvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7813:
  {evex} vprolvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7814:
  {evex} vprolvq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7815:
  {evex} vprolvq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7816:
  {evex} vprolvq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7817:
  {evex} vprolvq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7818:
  {evex} vprolvq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7819:
  {evex} vprolvq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7820:
  {evex} vprolvq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7821:
  {evex} vprorvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7822:
  {evex} vprorvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7823:
  {evex} vprorvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7824:
  {evex} vprorvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7825:
  {evex} vprorvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7826:
  {evex} vprorvd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7827:
  {evex} vprorvd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7828:
  {evex} vprorvd xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7829:
  {evex} vprorvd xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7830:
  {evex} vprorvd xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7831:
  {evex} vprorvd xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7832:
  {evex} vprorvd xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7833:
  {evex} vprorvd xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7834:
  {evex} vprorvd xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7835:
  {evex} vprorvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7836:
  {evex} vprorvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7837:
  {evex} vprorvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7838:
  {evex} vprorvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7839:
  {evex} vprorvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7840:
  {evex} vprorvd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7841:
  {evex} vprorvd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7842:
  {evex} vprorvd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7843:
  {evex} vprorvd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7844:
  {evex} vprorvd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7845:
  {evex} vprorvd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7846:
  {evex} vprorvd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7847:
  {evex} vprorvd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7848:
  {evex} vprorvd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7849:
  {evex} vprorvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7850:
  {evex} vprorvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7851:
  {evex} vprorvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7852:
  {evex} vprorvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7853:
  {evex} vprorvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7854:
  {evex} vprorvd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7855:
  {evex} vprorvd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7856:
  {evex} vprorvd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7857:
  {evex} vprorvd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7858:
  {evex} vprorvd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7859:
  {evex} vprorvd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7860:
  {evex} vprorvd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7861:
  {evex} vprorvd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7862:
  {evex} vprorvd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7863:
  {evex} vprorvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7864:
  {evex} vprorvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7865:
  {evex} vprorvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7866:
  {evex} vprorvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7867:
  {evex} vprorvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7868:
  {evex} vprorvq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7869:
  {evex} vprorvq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7870:
  {evex} vprorvq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7871:
  {evex} vprorvq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7872:
  {evex} vprorvq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7873:
  {evex} vprorvq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7874:
  {evex} vprorvq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7875:
  {evex} vprorvq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7876:
  {evex} vprorvq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7877:
  {evex} vprorvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7878:
  {evex} vprorvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7879:
  {evex} vprorvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7880:
  {evex} vprorvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7881:
  {evex} vprorvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7882:
  {evex} vprorvq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7883:
  {evex} vprorvq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7884:
  {evex} vprorvq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7885:
  {evex} vprorvq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7886:
  {evex} vprorvq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7887:
  {evex} vprorvq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7888:
  {evex} vprorvq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7889:
  {evex} vprorvq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7890:
  {evex} vprorvq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7891:
  {evex} vprorvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7892:
  {evex} vprorvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7893:
  {evex} vprorvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7894:
  {evex} vprorvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7895:
  {evex} vprorvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7896:
  {evex} vprorvq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7897:
  {evex} vprorvq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7898:
  {evex} vprorvq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7899:
  {evex} vprorvq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7900:
  {evex} vprorvq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7901:
  {evex} vprorvq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7902:
  {evex} vprorvq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7903:
  {evex} vprorvq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7904:
  {evex} vprorvq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7905:
  {evex} vpmulld xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7906:
  {evex} vpmulld xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7907:
  {evex} vpmulld xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7908:
  {evex} vpmulld xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7909:
  {evex} vpmulld xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7910:
  {evex} vpmulld xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7911:
  {evex} vpmulld xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7912:
  {evex} vpmulld xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_7913:
  {evex} vpmulld xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_7914:
  {evex} vpmulld xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_7915:
  {evex} vpmulld xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_7916:
  {evex} vpmulld xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_7917:
  {evex} vpmulld xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_7918:
  {evex} vpmulld xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_7919:
  {evex} vpmulld ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7920:
  {evex} vpmulld ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7921:
  {evex} vpmulld ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7922:
  {evex} vpmulld ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7923:
  {evex} vpmulld ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7924:
  {evex} vpmulld ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7925:
  {evex} vpmulld ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7926:
  {evex} vpmulld ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_7927:
  {evex} vpmulld ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_7928:
  {evex} vpmulld ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_7929:
  {evex} vpmulld ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_7930:
  {evex} vpmulld ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_7931:
  {evex} vpmulld ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_7932:
  {evex} vpmulld ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_7933:
  {evex} vpmulld zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7934:
  {evex} vpmulld zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7935:
  {evex} vpmulld zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7936:
  {evex} vpmulld zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7937:
  {evex} vpmulld zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7938:
  {evex} vpmulld zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7939:
  {evex} vpmulld zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7940:
  {evex} vpmulld zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_7941:
  {evex} vpmulld zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_7942:
  {evex} vpmulld zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_7943:
  {evex} vpmulld zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_7944:
  {evex} vpmulld zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_7945:
  {evex} vpmulld zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_7946:
  {evex} vpmulld zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_7947:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7948:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7949:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7950:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7951:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7952:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7953:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7954:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7955:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7956:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7957:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_7958:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_7959:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_7960:
  {evex} vpmuldq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_7961:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_7962:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_7963:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_7964:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_7965:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_7966:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_7967:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_7968:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_7969:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_7970:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_7971:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_7972:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_7973:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_7974:
  {evex} vpmuldq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_7975:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_7976:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_7977:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_7978:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_7979:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_7980:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_7981:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_7982:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_7983:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_7984:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_7985:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_7986:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_7987:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_7988:
  {evex} vpmuldq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_7989:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_7990:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_7991:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_7992:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_7993:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_7994:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_7995:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_7996:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_7997:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_7998:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_7999:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_8000:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_8001:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_8002:
  {evex} vpmuludq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_8003:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_8004:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_8005:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_8006:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_8007:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_8008:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_8009:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_8010:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_8011:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_8012:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_8013:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_8014:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_8015:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_8016:
  {evex} vpmuludq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_8017:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_8018:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_8019:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_8020:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_8021:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_8022:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_8023:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_8024:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_8025:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_8026:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_8027:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_8028:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_8029:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_8030:
  {evex} vpmuludq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_8031:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8032:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8033:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8034:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [64]
evex_8035:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8036:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8037:
  addr32 {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8038:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8039:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8040:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8041:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8042:
  {evex} vpandd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8043:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8044:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8045:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8046:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8047:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8048:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8049:
  addr32 {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8050:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8051:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8052:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8053:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8054:
  {evex} vpandq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8055:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8056:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8057:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8058:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [64]
evex_8059:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8060:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8061:
  addr32 {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8062:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8063:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8064:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8065:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8066:
  {evex} vpandnd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8067:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8068:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8069:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8070:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8071:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8072:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8073:
  addr32 {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8074:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8075:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8076:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8077:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8078:
  {evex} vpandnq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8079:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8080:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8081:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8082:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [64]
evex_8083:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8084:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8085:
  addr32 {evex} vpord zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8086:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8087:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8088:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8089:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8090:
  {evex} vpord zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8091:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8092:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8093:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8094:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8095:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8096:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8097:
  addr32 {evex} vporq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8098:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8099:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8100:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8101:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8102:
  {evex} vporq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8103:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8104:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8105:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8106:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [64]
evex_8107:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8108:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8109:
  addr32 {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8110:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8111:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8112:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8113:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8114:
  {evex} vpminsd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8115:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8116:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8117:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8118:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8119:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8120:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8121:
  addr32 {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8122:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8123:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8124:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8125:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8126:
  {evex} vpminsq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8127:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8128:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8129:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8130:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [64]
evex_8131:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8132:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8133:
  addr32 {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8134:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8135:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8136:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8137:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8138:
  {evex} vpminud zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8139:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8140:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8141:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8142:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8143:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8144:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8145:
  addr32 {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8146:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8147:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8148:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8149:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8150:
  {evex} vpminuq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8151:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8152:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8153:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8154:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [64]
evex_8155:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8156:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8157:
  addr32 {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8158:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8159:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8160:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8161:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8162:
  {evex} vpmaxsd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8163:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8164:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8165:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8166:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8167:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8168:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8169:
  addr32 {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8170:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8171:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8172:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8173:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8174:
  {evex} vpmaxsq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8175:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8176:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8177:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8178:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [64]
evex_8179:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8180:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8181:
  addr32 {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8182:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8183:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8184:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8185:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8186:
  {evex} vpmaxud zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8187:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8188:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8189:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8190:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8191:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8192:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8193:
  addr32 {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8194:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8195:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8196:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8197:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8198:
  {evex} vpmaxuq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8199:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8200:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8201:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8202:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [64]
evex_8203:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8204:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8205:
  addr32 {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8206:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8207:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8208:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8209:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8210:
  {evex} vpsllvd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8211:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8212:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8213:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8214:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8215:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8216:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8217:
  addr32 {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8218:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8219:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8220:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8221:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8222:
  {evex} vpsllvq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8223:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8224:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8225:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8226:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [64]
evex_8227:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8228:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8229:
  addr32 {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8230:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8231:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8232:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8233:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8234:
  {evex} vpsrlvd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8235:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8236:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8237:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8238:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8239:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8240:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8241:
  addr32 {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8242:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8243:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8244:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8245:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8246:
  {evex} vpsrlvq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8247:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8248:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8249:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8250:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [64]
evex_8251:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8252:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8253:
  addr32 {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8254:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8255:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8256:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8257:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8258:
  {evex} vpsravd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8259:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8260:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8261:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8262:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8263:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8264:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8265:
  addr32 {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8266:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8267:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8268:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8269:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8270:
  {evex} vpsravq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8271:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8272:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8273:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8274:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [64]
evex_8275:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8276:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8277:
  addr32 {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8278:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8279:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8280:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8281:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8282:
  {evex} vprolvd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8283:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8284:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8285:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8286:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8287:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8288:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8289:
  addr32 {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8290:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8291:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8292:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8293:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8294:
  {evex} vprolvq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8295:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8296:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8297:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8298:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [64]
evex_8299:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8300:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8301:
  addr32 {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8302:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8303:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8304:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8305:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8306:
  {evex} vprorvd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8307:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8308:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8309:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8310:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8311:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8312:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8313:
  addr32 {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8314:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8315:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8316:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8317:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8318:
  {evex} vprorvq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8319:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8320:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8321:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8322:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [64]
evex_8323:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8324:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8325:
  addr32 {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8326:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8327:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8328:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8329:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8330:
  {evex} vpmulld zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8331:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8332:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8333:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8334:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8335:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8336:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8337:
  addr32 {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8338:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8339:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8340:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8341:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8342:
  {evex} vpmuldq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8343:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_8344:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_8345:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_8346:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [64]
evex_8347:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_8348:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_8349:
  addr32 {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_8350:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_8351:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_8352:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_8353:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_8354:
  {evex} vpmuludq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_8355:
  {evex} vpandd xmm0{k1}, xmm0, xmm0
evex_8356:
  {evex} vpandd xmm31{k1}, xmm31, xmm31
evex_8357:
  {evex} vpandd xmm17{k1}, xmm17, xmm2
evex_8358:
  {evex} vpandd xmm17{k1}, xmm2, xmm17
evex_8359:
  {evex} vpandd xmm2{k1}, xmm17, xmm17
evex_8360:
  {evex} vpandd ymm0{k1}, ymm0, ymm0
evex_8361:
  {evex} vpandd ymm31{k1}, ymm31, ymm31
evex_8362:
  {evex} vpandd ymm17{k1}, ymm17, ymm2
evex_8363:
  {evex} vpandd ymm17{k1}, ymm2, ymm17
evex_8364:
  {evex} vpandd ymm2{k1}, ymm17, ymm17
evex_8365:
  {evex} vpandd zmm0{k1}, zmm0, zmm0
evex_8366:
  {evex} vpandd zmm31{k1}, zmm31, zmm31
evex_8367:
  {evex} vpandd zmm17{k1}, zmm17, zmm2
evex_8368:
  {evex} vpandd zmm17{k1}, zmm2, zmm17
evex_8369:
  {evex} vpandd zmm2{k1}, zmm17, zmm17
evex_8370:
  {evex} vpandq xmm0{k1}, xmm0, xmm0
evex_8371:
  {evex} vpandq xmm31{k1}, xmm31, xmm31
evex_8372:
  {evex} vpandq xmm17{k1}, xmm17, xmm2
evex_8373:
  {evex} vpandq xmm17{k1}, xmm2, xmm17
evex_8374:
  {evex} vpandq xmm2{k1}, xmm17, xmm17
evex_8375:
  {evex} vpandq ymm0{k1}, ymm0, ymm0
evex_8376:
  {evex} vpandq ymm31{k1}, ymm31, ymm31
evex_8377:
  {evex} vpandq ymm17{k1}, ymm17, ymm2
evex_8378:
  {evex} vpandq ymm17{k1}, ymm2, ymm17
evex_8379:
  {evex} vpandq ymm2{k1}, ymm17, ymm17
evex_8380:
  {evex} vpandq zmm0{k1}, zmm0, zmm0
evex_8381:
  {evex} vpandq zmm31{k1}, zmm31, zmm31
evex_8382:
  {evex} vpandq zmm17{k1}, zmm17, zmm2
evex_8383:
  {evex} vpandq zmm17{k1}, zmm2, zmm17
evex_8384:
  {evex} vpandq zmm2{k1}, zmm17, zmm17
evex_8385:
  {evex} vpandnd xmm0{k1}, xmm0, xmm0
evex_8386:
  {evex} vpandnd xmm31{k1}, xmm31, xmm31
evex_8387:
  {evex} vpandnd xmm17{k1}, xmm17, xmm2
evex_8388:
  {evex} vpandnd xmm17{k1}, xmm2, xmm17
evex_8389:
  {evex} vpandnd xmm2{k1}, xmm17, xmm17
evex_8390:
  {evex} vpandnd ymm0{k1}, ymm0, ymm0
evex_8391:
  {evex} vpandnd ymm31{k1}, ymm31, ymm31
evex_8392:
  {evex} vpandnd ymm17{k1}, ymm17, ymm2
evex_8393:
  {evex} vpandnd ymm17{k1}, ymm2, ymm17
evex_8394:
  {evex} vpandnd ymm2{k1}, ymm17, ymm17
evex_8395:
  {evex} vpandnd zmm0{k1}, zmm0, zmm0
evex_8396:
  {evex} vpandnd zmm31{k1}, zmm31, zmm31
evex_8397:
  {evex} vpandnd zmm17{k1}, zmm17, zmm2
evex_8398:
  {evex} vpandnd zmm17{k1}, zmm2, zmm17
evex_8399:
  {evex} vpandnd zmm2{k1}, zmm17, zmm17
evex_8400:
  {evex} vpandnq xmm0{k1}, xmm0, xmm0
evex_8401:
  {evex} vpandnq xmm31{k1}, xmm31, xmm31
evex_8402:
  {evex} vpandnq xmm17{k1}, xmm17, xmm2
evex_8403:
  {evex} vpandnq xmm17{k1}, xmm2, xmm17
evex_8404:
  {evex} vpandnq xmm2{k1}, xmm17, xmm17
evex_8405:
  {evex} vpandnq ymm0{k1}, ymm0, ymm0
evex_8406:
  {evex} vpandnq ymm31{k1}, ymm31, ymm31
evex_8407:
  {evex} vpandnq ymm17{k1}, ymm17, ymm2
evex_8408:
  {evex} vpandnq ymm17{k1}, ymm2, ymm17
evex_8409:
  {evex} vpandnq ymm2{k1}, ymm17, ymm17
evex_8410:
  {evex} vpandnq zmm0{k1}, zmm0, zmm0
evex_8411:
  {evex} vpandnq zmm31{k1}, zmm31, zmm31
evex_8412:
  {evex} vpandnq zmm17{k1}, zmm17, zmm2
evex_8413:
  {evex} vpandnq zmm17{k1}, zmm2, zmm17
evex_8414:
  {evex} vpandnq zmm2{k1}, zmm17, zmm17
evex_8415:
  {evex} vpord xmm0{k1}, xmm0, xmm0
evex_8416:
  {evex} vpord xmm31{k1}, xmm31, xmm31
evex_8417:
  {evex} vpord xmm17{k1}, xmm17, xmm2
evex_8418:
  {evex} vpord xmm17{k1}, xmm2, xmm17
evex_8419:
  {evex} vpord xmm2{k1}, xmm17, xmm17
evex_8420:
  {evex} vpord ymm0{k1}, ymm0, ymm0
evex_8421:
  {evex} vpord ymm31{k1}, ymm31, ymm31
evex_8422:
  {evex} vpord ymm17{k1}, ymm17, ymm2
evex_8423:
  {evex} vpord ymm17{k1}, ymm2, ymm17
evex_8424:
  {evex} vpord ymm2{k1}, ymm17, ymm17
evex_8425:
  {evex} vpord zmm0{k1}, zmm0, zmm0
evex_8426:
  {evex} vpord zmm31{k1}, zmm31, zmm31
evex_8427:
  {evex} vpord zmm17{k1}, zmm17, zmm2
evex_8428:
  {evex} vpord zmm17{k1}, zmm2, zmm17
evex_8429:
  {evex} vpord zmm2{k1}, zmm17, zmm17
evex_8430:
  {evex} vporq xmm0{k1}, xmm0, xmm0
evex_8431:
  {evex} vporq xmm31{k1}, xmm31, xmm31
evex_8432:
  {evex} vporq xmm17{k1}, xmm17, xmm2
evex_8433:
  {evex} vporq xmm17{k1}, xmm2, xmm17
evex_8434:
  {evex} vporq xmm2{k1}, xmm17, xmm17
evex_8435:
  {evex} vporq ymm0{k1}, ymm0, ymm0
evex_8436:
  {evex} vporq ymm31{k1}, ymm31, ymm31
evex_8437:
  {evex} vporq ymm17{k1}, ymm17, ymm2
evex_8438:
  {evex} vporq ymm17{k1}, ymm2, ymm17
evex_8439:
  {evex} vporq ymm2{k1}, ymm17, ymm17
evex_8440:
  {evex} vporq zmm0{k1}, zmm0, zmm0
evex_8441:
  {evex} vporq zmm31{k1}, zmm31, zmm31
evex_8442:
  {evex} vporq zmm17{k1}, zmm17, zmm2
evex_8443:
  {evex} vporq zmm17{k1}, zmm2, zmm17
evex_8444:
  {evex} vporq zmm2{k1}, zmm17, zmm17
evex_8445:
  {evex} vpminsd xmm0{k1}, xmm0, xmm0
evex_8446:
  {evex} vpminsd xmm31{k1}, xmm31, xmm31
evex_8447:
  {evex} vpminsd xmm17{k1}, xmm17, xmm2
evex_8448:
  {evex} vpminsd xmm17{k1}, xmm2, xmm17
evex_8449:
  {evex} vpminsd xmm2{k1}, xmm17, xmm17
evex_8450:
  {evex} vpminsd ymm0{k1}, ymm0, ymm0
evex_8451:
  {evex} vpminsd ymm31{k1}, ymm31, ymm31
evex_8452:
  {evex} vpminsd ymm17{k1}, ymm17, ymm2
evex_8453:
  {evex} vpminsd ymm17{k1}, ymm2, ymm17
evex_8454:
  {evex} vpminsd ymm2{k1}, ymm17, ymm17
evex_8455:
  {evex} vpminsd zmm0{k1}, zmm0, zmm0
evex_8456:
  {evex} vpminsd zmm31{k1}, zmm31, zmm31
evex_8457:
  {evex} vpminsd zmm17{k1}, zmm17, zmm2
evex_8458:
  {evex} vpminsd zmm17{k1}, zmm2, zmm17
evex_8459:
  {evex} vpminsd zmm2{k1}, zmm17, zmm17
evex_8460:
  {evex} vpminsq xmm0{k1}, xmm0, xmm0
evex_8461:
  {evex} vpminsq xmm31{k1}, xmm31, xmm31
evex_8462:
  {evex} vpminsq xmm17{k1}, xmm17, xmm2
evex_8463:
  {evex} vpminsq xmm17{k1}, xmm2, xmm17
evex_8464:
  {evex} vpminsq xmm2{k1}, xmm17, xmm17
evex_8465:
  {evex} vpminsq ymm0{k1}, ymm0, ymm0
evex_8466:
  {evex} vpminsq ymm31{k1}, ymm31, ymm31
evex_8467:
  {evex} vpminsq ymm17{k1}, ymm17, ymm2
evex_8468:
  {evex} vpminsq ymm17{k1}, ymm2, ymm17
evex_8469:
  {evex} vpminsq ymm2{k1}, ymm17, ymm17
evex_8470:
  {evex} vpminsq zmm0{k1}, zmm0, zmm0
evex_8471:
  {evex} vpminsq zmm31{k1}, zmm31, zmm31
evex_8472:
  {evex} vpminsq zmm17{k1}, zmm17, zmm2
evex_8473:
  {evex} vpminsq zmm17{k1}, zmm2, zmm17
evex_8474:
  {evex} vpminsq zmm2{k1}, zmm17, zmm17
evex_8475:
  {evex} vpminud xmm0{k1}, xmm0, xmm0
evex_8476:
  {evex} vpminud xmm31{k1}, xmm31, xmm31
evex_8477:
  {evex} vpminud xmm17{k1}, xmm17, xmm2
evex_8478:
  {evex} vpminud xmm17{k1}, xmm2, xmm17
evex_8479:
  {evex} vpminud xmm2{k1}, xmm17, xmm17
evex_8480:
  {evex} vpminud ymm0{k1}, ymm0, ymm0
evex_8481:
  {evex} vpminud ymm31{k1}, ymm31, ymm31
evex_8482:
  {evex} vpminud ymm17{k1}, ymm17, ymm2
evex_8483:
  {evex} vpminud ymm17{k1}, ymm2, ymm17
evex_8484:
  {evex} vpminud ymm2{k1}, ymm17, ymm17
evex_8485:
  {evex} vpminud zmm0{k1}, zmm0, zmm0
evex_8486:
  {evex} vpminud zmm31{k1}, zmm31, zmm31
evex_8487:
  {evex} vpminud zmm17{k1}, zmm17, zmm2
evex_8488:
  {evex} vpminud zmm17{k1}, zmm2, zmm17
evex_8489:
  {evex} vpminud zmm2{k1}, zmm17, zmm17
evex_8490:
  {evex} vpminuq xmm0{k1}, xmm0, xmm0
evex_8491:
  {evex} vpminuq xmm31{k1}, xmm31, xmm31
evex_8492:
  {evex} vpminuq xmm17{k1}, xmm17, xmm2
evex_8493:
  {evex} vpminuq xmm17{k1}, xmm2, xmm17
evex_8494:
  {evex} vpminuq xmm2{k1}, xmm17, xmm17
evex_8495:
  {evex} vpminuq ymm0{k1}, ymm0, ymm0
evex_8496:
  {evex} vpminuq ymm31{k1}, ymm31, ymm31
evex_8497:
  {evex} vpminuq ymm17{k1}, ymm17, ymm2
evex_8498:
  {evex} vpminuq ymm17{k1}, ymm2, ymm17
evex_8499:
  {evex} vpminuq ymm2{k1}, ymm17, ymm17
evex_8500:
  {evex} vpminuq zmm0{k1}, zmm0, zmm0
evex_8501:
  {evex} vpminuq zmm31{k1}, zmm31, zmm31
evex_8502:
  {evex} vpminuq zmm17{k1}, zmm17, zmm2
evex_8503:
  {evex} vpminuq zmm17{k1}, zmm2, zmm17
evex_8504:
  {evex} vpminuq zmm2{k1}, zmm17, zmm17
evex_8505:
  {evex} vpmaxsd xmm0{k1}, xmm0, xmm0
evex_8506:
  {evex} vpmaxsd xmm31{k1}, xmm31, xmm31
evex_8507:
  {evex} vpmaxsd xmm17{k1}, xmm17, xmm2
evex_8508:
  {evex} vpmaxsd xmm17{k1}, xmm2, xmm17
evex_8509:
  {evex} vpmaxsd xmm2{k1}, xmm17, xmm17
evex_8510:
  {evex} vpmaxsd ymm0{k1}, ymm0, ymm0
evex_8511:
  {evex} vpmaxsd ymm31{k1}, ymm31, ymm31
evex_8512:
  {evex} vpmaxsd ymm17{k1}, ymm17, ymm2
evex_8513:
  {evex} vpmaxsd ymm17{k1}, ymm2, ymm17
evex_8514:
  {evex} vpmaxsd ymm2{k1}, ymm17, ymm17
evex_8515:
  {evex} vpmaxsd zmm0{k1}, zmm0, zmm0
evex_8516:
  {evex} vpmaxsd zmm31{k1}, zmm31, zmm31
evex_8517:
  {evex} vpmaxsd zmm17{k1}, zmm17, zmm2
evex_8518:
  {evex} vpmaxsd zmm17{k1}, zmm2, zmm17
evex_8519:
  {evex} vpmaxsd zmm2{k1}, zmm17, zmm17
evex_8520:
  {evex} vpmaxsq xmm0{k1}, xmm0, xmm0
evex_8521:
  {evex} vpmaxsq xmm31{k1}, xmm31, xmm31
evex_8522:
  {evex} vpmaxsq xmm17{k1}, xmm17, xmm2
evex_8523:
  {evex} vpmaxsq xmm17{k1}, xmm2, xmm17
evex_8524:
  {evex} vpmaxsq xmm2{k1}, xmm17, xmm17
evex_8525:
  {evex} vpmaxsq ymm0{k1}, ymm0, ymm0
evex_8526:
  {evex} vpmaxsq ymm31{k1}, ymm31, ymm31
evex_8527:
  {evex} vpmaxsq ymm17{k1}, ymm17, ymm2
evex_8528:
  {evex} vpmaxsq ymm17{k1}, ymm2, ymm17
evex_8529:
  {evex} vpmaxsq ymm2{k1}, ymm17, ymm17
evex_8530:
  {evex} vpmaxsq zmm0{k1}, zmm0, zmm0
evex_8531:
  {evex} vpmaxsq zmm31{k1}, zmm31, zmm31
evex_8532:
  {evex} vpmaxsq zmm17{k1}, zmm17, zmm2
evex_8533:
  {evex} vpmaxsq zmm17{k1}, zmm2, zmm17
evex_8534:
  {evex} vpmaxsq zmm2{k1}, zmm17, zmm17
evex_8535:
  {evex} vpmaxud xmm0{k1}, xmm0, xmm0
evex_8536:
  {evex} vpmaxud xmm31{k1}, xmm31, xmm31
evex_8537:
  {evex} vpmaxud xmm17{k1}, xmm17, xmm2
evex_8538:
  {evex} vpmaxud xmm17{k1}, xmm2, xmm17
evex_8539:
  {evex} vpmaxud xmm2{k1}, xmm17, xmm17
evex_8540:
  {evex} vpmaxud ymm0{k1}, ymm0, ymm0
evex_8541:
  {evex} vpmaxud ymm31{k1}, ymm31, ymm31
evex_8542:
  {evex} vpmaxud ymm17{k1}, ymm17, ymm2
evex_8543:
  {evex} vpmaxud ymm17{k1}, ymm2, ymm17
evex_8544:
  {evex} vpmaxud ymm2{k1}, ymm17, ymm17
evex_8545:
  {evex} vpmaxud zmm0{k1}, zmm0, zmm0
evex_8546:
  {evex} vpmaxud zmm31{k1}, zmm31, zmm31
evex_8547:
  {evex} vpmaxud zmm17{k1}, zmm17, zmm2
evex_8548:
  {evex} vpmaxud zmm17{k1}, zmm2, zmm17
evex_8549:
  {evex} vpmaxud zmm2{k1}, zmm17, zmm17
evex_8550:
  {evex} vpmaxuq xmm0{k1}, xmm0, xmm0
evex_8551:
  {evex} vpmaxuq xmm31{k1}, xmm31, xmm31
evex_8552:
  {evex} vpmaxuq xmm17{k1}, xmm17, xmm2
evex_8553:
  {evex} vpmaxuq xmm17{k1}, xmm2, xmm17
evex_8554:
  {evex} vpmaxuq xmm2{k1}, xmm17, xmm17
evex_8555:
  {evex} vpmaxuq ymm0{k1}, ymm0, ymm0
evex_8556:
  {evex} vpmaxuq ymm31{k1}, ymm31, ymm31
evex_8557:
  {evex} vpmaxuq ymm17{k1}, ymm17, ymm2
evex_8558:
  {evex} vpmaxuq ymm17{k1}, ymm2, ymm17
evex_8559:
  {evex} vpmaxuq ymm2{k1}, ymm17, ymm17
evex_8560:
  {evex} vpmaxuq zmm0{k1}, zmm0, zmm0
evex_8561:
  {evex} vpmaxuq zmm31{k1}, zmm31, zmm31
evex_8562:
  {evex} vpmaxuq zmm17{k1}, zmm17, zmm2
evex_8563:
  {evex} vpmaxuq zmm17{k1}, zmm2, zmm17
evex_8564:
  {evex} vpmaxuq zmm2{k1}, zmm17, zmm17
evex_8565:
  {evex} vpsllvd xmm0{k1}, xmm0, xmm0
evex_8566:
  {evex} vpsllvd xmm31{k1}, xmm31, xmm31
evex_8567:
  {evex} vpsllvd xmm17{k1}, xmm17, xmm2
evex_8568:
  {evex} vpsllvd xmm17{k1}, xmm2, xmm17
evex_8569:
  {evex} vpsllvd xmm2{k1}, xmm17, xmm17
evex_8570:
  {evex} vpsllvd ymm0{k1}, ymm0, ymm0
evex_8571:
  {evex} vpsllvd ymm31{k1}, ymm31, ymm31
evex_8572:
  {evex} vpsllvd ymm17{k1}, ymm17, ymm2
evex_8573:
  {evex} vpsllvd ymm17{k1}, ymm2, ymm17
evex_8574:
  {evex} vpsllvd ymm2{k1}, ymm17, ymm17
evex_8575:
  {evex} vpsllvd zmm0{k1}, zmm0, zmm0
evex_8576:
  {evex} vpsllvd zmm31{k1}, zmm31, zmm31
evex_8577:
  {evex} vpsllvd zmm17{k1}, zmm17, zmm2
evex_8578:
  {evex} vpsllvd zmm17{k1}, zmm2, zmm17
evex_8579:
  {evex} vpsllvd zmm2{k1}, zmm17, zmm17
evex_8580:
  {evex} vpsllvq xmm0{k1}, xmm0, xmm0
evex_8581:
  {evex} vpsllvq xmm31{k1}, xmm31, xmm31
evex_8582:
  {evex} vpsllvq xmm17{k1}, xmm17, xmm2
evex_8583:
  {evex} vpsllvq xmm17{k1}, xmm2, xmm17
evex_8584:
  {evex} vpsllvq xmm2{k1}, xmm17, xmm17
evex_8585:
  {evex} vpsllvq ymm0{k1}, ymm0, ymm0
evex_8586:
  {evex} vpsllvq ymm31{k1}, ymm31, ymm31
evex_8587:
  {evex} vpsllvq ymm17{k1}, ymm17, ymm2
evex_8588:
  {evex} vpsllvq ymm17{k1}, ymm2, ymm17
evex_8589:
  {evex} vpsllvq ymm2{k1}, ymm17, ymm17
evex_8590:
  {evex} vpsllvq zmm0{k1}, zmm0, zmm0
evex_8591:
  {evex} vpsllvq zmm31{k1}, zmm31, zmm31
evex_8592:
  {evex} vpsllvq zmm17{k1}, zmm17, zmm2
evex_8593:
  {evex} vpsllvq zmm17{k1}, zmm2, zmm17
evex_8594:
  {evex} vpsllvq zmm2{k1}, zmm17, zmm17
evex_8595:
  {evex} vpsrlvd xmm0{k1}, xmm0, xmm0
evex_8596:
  {evex} vpsrlvd xmm31{k1}, xmm31, xmm31
evex_8597:
  {evex} vpsrlvd xmm17{k1}, xmm17, xmm2
evex_8598:
  {evex} vpsrlvd xmm17{k1}, xmm2, xmm17
evex_8599:
  {evex} vpsrlvd xmm2{k1}, xmm17, xmm17
evex_8600:
  {evex} vpsrlvd ymm0{k1}, ymm0, ymm0
evex_8601:
  {evex} vpsrlvd ymm31{k1}, ymm31, ymm31
evex_8602:
  {evex} vpsrlvd ymm17{k1}, ymm17, ymm2
evex_8603:
  {evex} vpsrlvd ymm17{k1}, ymm2, ymm17
evex_8604:
  {evex} vpsrlvd ymm2{k1}, ymm17, ymm17
evex_8605:
  {evex} vpsrlvd zmm0{k1}, zmm0, zmm0
evex_8606:
  {evex} vpsrlvd zmm31{k1}, zmm31, zmm31
evex_8607:
  {evex} vpsrlvd zmm17{k1}, zmm17, zmm2
evex_8608:
  {evex} vpsrlvd zmm17{k1}, zmm2, zmm17
evex_8609:
  {evex} vpsrlvd zmm2{k1}, zmm17, zmm17
evex_8610:
  {evex} vpsrlvq xmm0{k1}, xmm0, xmm0
evex_8611:
  {evex} vpsrlvq xmm31{k1}, xmm31, xmm31
evex_8612:
  {evex} vpsrlvq xmm17{k1}, xmm17, xmm2
evex_8613:
  {evex} vpsrlvq xmm17{k1}, xmm2, xmm17
evex_8614:
  {evex} vpsrlvq xmm2{k1}, xmm17, xmm17
evex_8615:
  {evex} vpsrlvq ymm0{k1}, ymm0, ymm0
evex_8616:
  {evex} vpsrlvq ymm31{k1}, ymm31, ymm31
evex_8617:
  {evex} vpsrlvq ymm17{k1}, ymm17, ymm2
evex_8618:
  {evex} vpsrlvq ymm17{k1}, ymm2, ymm17
evex_8619:
  {evex} vpsrlvq ymm2{k1}, ymm17, ymm17
evex_8620:
  {evex} vpsrlvq zmm0{k1}, zmm0, zmm0
evex_8621:
  {evex} vpsrlvq zmm31{k1}, zmm31, zmm31
evex_8622:
  {evex} vpsrlvq zmm17{k1}, zmm17, zmm2
evex_8623:
  {evex} vpsrlvq zmm17{k1}, zmm2, zmm17
evex_8624:
  {evex} vpsrlvq zmm2{k1}, zmm17, zmm17
evex_8625:
  {evex} vpsravd xmm0{k1}, xmm0, xmm0
evex_8626:
  {evex} vpsravd xmm31{k1}, xmm31, xmm31
evex_8627:
  {evex} vpsravd xmm17{k1}, xmm17, xmm2
evex_8628:
  {evex} vpsravd xmm17{k1}, xmm2, xmm17
evex_8629:
  {evex} vpsravd xmm2{k1}, xmm17, xmm17
evex_8630:
  {evex} vpsravd ymm0{k1}, ymm0, ymm0
evex_8631:
  {evex} vpsravd ymm31{k1}, ymm31, ymm31
evex_8632:
  {evex} vpsravd ymm17{k1}, ymm17, ymm2
evex_8633:
  {evex} vpsravd ymm17{k1}, ymm2, ymm17
evex_8634:
  {evex} vpsravd ymm2{k1}, ymm17, ymm17
evex_8635:
  {evex} vpsravd zmm0{k1}, zmm0, zmm0
evex_8636:
  {evex} vpsravd zmm31{k1}, zmm31, zmm31
evex_8637:
  {evex} vpsravd zmm17{k1}, zmm17, zmm2
evex_8638:
  {evex} vpsravd zmm17{k1}, zmm2, zmm17
evex_8639:
  {evex} vpsravd zmm2{k1}, zmm17, zmm17
evex_8640:
  {evex} vpsravq xmm0{k1}, xmm0, xmm0
evex_8641:
  {evex} vpsravq xmm31{k1}, xmm31, xmm31
evex_8642:
  {evex} vpsravq xmm17{k1}, xmm17, xmm2
evex_8643:
  {evex} vpsravq xmm17{k1}, xmm2, xmm17
evex_8644:
  {evex} vpsravq xmm2{k1}, xmm17, xmm17
evex_8645:
  {evex} vpsravq ymm0{k1}, ymm0, ymm0
evex_8646:
  {evex} vpsravq ymm31{k1}, ymm31, ymm31
evex_8647:
  {evex} vpsravq ymm17{k1}, ymm17, ymm2
evex_8648:
  {evex} vpsravq ymm17{k1}, ymm2, ymm17
evex_8649:
  {evex} vpsravq ymm2{k1}, ymm17, ymm17
evex_8650:
  {evex} vpsravq zmm0{k1}, zmm0, zmm0
evex_8651:
  {evex} vpsravq zmm31{k1}, zmm31, zmm31
evex_8652:
  {evex} vpsravq zmm17{k1}, zmm17, zmm2
evex_8653:
  {evex} vpsravq zmm17{k1}, zmm2, zmm17
evex_8654:
  {evex} vpsravq zmm2{k1}, zmm17, zmm17
evex_8655:
  {evex} vprolvd xmm0{k1}, xmm0, xmm0
evex_8656:
  {evex} vprolvd xmm31{k1}, xmm31, xmm31
evex_8657:
  {evex} vprolvd xmm17{k1}, xmm17, xmm2
evex_8658:
  {evex} vprolvd xmm17{k1}, xmm2, xmm17
evex_8659:
  {evex} vprolvd xmm2{k1}, xmm17, xmm17
evex_8660:
  {evex} vprolvd ymm0{k1}, ymm0, ymm0
evex_8661:
  {evex} vprolvd ymm31{k1}, ymm31, ymm31
evex_8662:
  {evex} vprolvd ymm17{k1}, ymm17, ymm2
evex_8663:
  {evex} vprolvd ymm17{k1}, ymm2, ymm17
evex_8664:
  {evex} vprolvd ymm2{k1}, ymm17, ymm17
evex_8665:
  {evex} vprolvd zmm0{k1}, zmm0, zmm0
evex_8666:
  {evex} vprolvd zmm31{k1}, zmm31, zmm31
evex_8667:
  {evex} vprolvd zmm17{k1}, zmm17, zmm2
evex_8668:
  {evex} vprolvd zmm17{k1}, zmm2, zmm17
evex_8669:
  {evex} vprolvd zmm2{k1}, zmm17, zmm17
evex_8670:
  {evex} vprolvq xmm0{k1}, xmm0, xmm0
evex_8671:
  {evex} vprolvq xmm31{k1}, xmm31, xmm31
evex_8672:
  {evex} vprolvq xmm17{k1}, xmm17, xmm2
evex_8673:
  {evex} vprolvq xmm17{k1}, xmm2, xmm17
evex_8674:
  {evex} vprolvq xmm2{k1}, xmm17, xmm17
evex_8675:
  {evex} vprolvq ymm0{k1}, ymm0, ymm0
evex_8676:
  {evex} vprolvq ymm31{k1}, ymm31, ymm31
evex_8677:
  {evex} vprolvq ymm17{k1}, ymm17, ymm2
evex_8678:
  {evex} vprolvq ymm17{k1}, ymm2, ymm17
evex_8679:
  {evex} vprolvq ymm2{k1}, ymm17, ymm17
evex_8680:
  {evex} vprolvq zmm0{k1}, zmm0, zmm0
evex_8681:
  {evex} vprolvq zmm31{k1}, zmm31, zmm31
evex_8682:
  {evex} vprolvq zmm17{k1}, zmm17, zmm2
evex_8683:
  {evex} vprolvq zmm17{k1}, zmm2, zmm17
evex_8684:
  {evex} vprolvq zmm2{k1}, zmm17, zmm17
evex_8685:
  {evex} vprorvd xmm0{k1}, xmm0, xmm0
evex_8686:
  {evex} vprorvd xmm31{k1}, xmm31, xmm31
evex_8687:
  {evex} vprorvd xmm17{k1}, xmm17, xmm2
evex_8688:
  {evex} vprorvd xmm17{k1}, xmm2, xmm17
evex_8689:
  {evex} vprorvd xmm2{k1}, xmm17, xmm17
evex_8690:
  {evex} vprorvd ymm0{k1}, ymm0, ymm0
evex_8691:
  {evex} vprorvd ymm31{k1}, ymm31, ymm31
evex_8692:
  {evex} vprorvd ymm17{k1}, ymm17, ymm2
evex_8693:
  {evex} vprorvd ymm17{k1}, ymm2, ymm17
evex_8694:
  {evex} vprorvd ymm2{k1}, ymm17, ymm17
evex_8695:
  {evex} vprorvd zmm0{k1}, zmm0, zmm0
evex_8696:
  {evex} vprorvd zmm31{k1}, zmm31, zmm31
evex_8697:
  {evex} vprorvd zmm17{k1}, zmm17, zmm2
evex_8698:
  {evex} vprorvd zmm17{k1}, zmm2, zmm17
evex_8699:
  {evex} vprorvd zmm2{k1}, zmm17, zmm17
evex_8700:
  {evex} vprorvq xmm0{k1}, xmm0, xmm0
evex_8701:
  {evex} vprorvq xmm31{k1}, xmm31, xmm31
evex_8702:
  {evex} vprorvq xmm17{k1}, xmm17, xmm2
evex_8703:
  {evex} vprorvq xmm17{k1}, xmm2, xmm17
evex_8704:
  {evex} vprorvq xmm2{k1}, xmm17, xmm17
evex_8705:
  {evex} vprorvq ymm0{k1}, ymm0, ymm0
evex_8706:
  {evex} vprorvq ymm31{k1}, ymm31, ymm31
evex_8707:
  {evex} vprorvq ymm17{k1}, ymm17, ymm2
evex_8708:
  {evex} vprorvq ymm17{k1}, ymm2, ymm17
evex_8709:
  {evex} vprorvq ymm2{k1}, ymm17, ymm17
evex_8710:
  {evex} vprorvq zmm0{k1}, zmm0, zmm0
evex_8711:
  {evex} vprorvq zmm31{k1}, zmm31, zmm31
evex_8712:
  {evex} vprorvq zmm17{k1}, zmm17, zmm2
evex_8713:
  {evex} vprorvq zmm17{k1}, zmm2, zmm17
evex_8714:
  {evex} vprorvq zmm2{k1}, zmm17, zmm17
evex_8715:
  {evex} vpmulld xmm0{k1}, xmm0, xmm0
evex_8716:
  {evex} vpmulld xmm31{k1}, xmm31, xmm31
evex_8717:
  {evex} vpmulld xmm17{k1}, xmm17, xmm2
evex_8718:
  {evex} vpmulld xmm17{k1}, xmm2, xmm17
evex_8719:
  {evex} vpmulld xmm2{k1}, xmm17, xmm17
evex_8720:
  {evex} vpmulld ymm0{k1}, ymm0, ymm0
evex_8721:
  {evex} vpmulld ymm31{k1}, ymm31, ymm31
evex_8722:
  {evex} vpmulld ymm17{k1}, ymm17, ymm2
evex_8723:
  {evex} vpmulld ymm17{k1}, ymm2, ymm17
evex_8724:
  {evex} vpmulld ymm2{k1}, ymm17, ymm17
evex_8725:
  {evex} vpmulld zmm0{k1}, zmm0, zmm0
evex_8726:
  {evex} vpmulld zmm31{k1}, zmm31, zmm31
evex_8727:
  {evex} vpmulld zmm17{k1}, zmm17, zmm2
evex_8728:
  {evex} vpmulld zmm17{k1}, zmm2, zmm17
evex_8729:
  {evex} vpmulld zmm2{k1}, zmm17, zmm17
evex_8730:
  {evex} vpmuldq xmm0{k1}, xmm0, xmm0
evex_8731:
  {evex} vpmuldq xmm31{k1}, xmm31, xmm31
evex_8732:
  {evex} vpmuldq xmm17{k1}, xmm17, xmm2
evex_8733:
  {evex} vpmuldq xmm17{k1}, xmm2, xmm17
evex_8734:
  {evex} vpmuldq xmm2{k1}, xmm17, xmm17
evex_8735:
  {evex} vpmuldq ymm0{k1}, ymm0, ymm0
evex_8736:
  {evex} vpmuldq ymm31{k1}, ymm31, ymm31
evex_8737:
  {evex} vpmuldq ymm17{k1}, ymm17, ymm2
evex_8738:
  {evex} vpmuldq ymm17{k1}, ymm2, ymm17
evex_8739:
  {evex} vpmuldq ymm2{k1}, ymm17, ymm17
evex_8740:
  {evex} vpmuldq zmm0{k1}, zmm0, zmm0
evex_8741:
  {evex} vpmuldq zmm31{k1}, zmm31, zmm31
evex_8742:
  {evex} vpmuldq zmm17{k1}, zmm17, zmm2
evex_8743:
  {evex} vpmuldq zmm17{k1}, zmm2, zmm17
evex_8744:
  {evex} vpmuldq zmm2{k1}, zmm17, zmm17
evex_8745:
  {evex} vpmuludq xmm0{k1}, xmm0, xmm0
evex_8746:
  {evex} vpmuludq xmm31{k1}, xmm31, xmm31
evex_8747:
  {evex} vpmuludq xmm17{k1}, xmm17, xmm2
evex_8748:
  {evex} vpmuludq xmm17{k1}, xmm2, xmm17
evex_8749:
  {evex} vpmuludq xmm2{k1}, xmm17, xmm17
evex_8750:
  {evex} vpmuludq ymm0{k1}, ymm0, ymm0
evex_8751:
  {evex} vpmuludq ymm31{k1}, ymm31, ymm31
evex_8752:
  {evex} vpmuludq ymm17{k1}, ymm17, ymm2
evex_8753:
  {evex} vpmuludq ymm17{k1}, ymm2, ymm17
evex_8754:
  {evex} vpmuludq ymm2{k1}, ymm17, ymm17
evex_8755:
  {evex} vpmuludq zmm0{k1}, zmm0, zmm0
evex_8756:
  {evex} vpmuludq zmm31{k1}, zmm31, zmm31
evex_8757:
  {evex} vpmuludq zmm17{k1}, zmm17, zmm2
evex_8758:
  {evex} vpmuludq zmm17{k1}, zmm2, zmm17
evex_8759:
  {evex} vpmuludq zmm2{k1}, zmm17, zmm17
