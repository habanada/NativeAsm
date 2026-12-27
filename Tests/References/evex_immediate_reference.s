.intel_syntax noprefix
.text
evex_24540:
  {evex} valignd xmm17, xmm18, xmm31, 27
evex_24541:
  {evex} valignd xmm17, xmm18, xmmword ptr [r13+r12*4+64], 27
evex_24542:
  {evex} valignd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}, 27
evex_24543:
  {evex} valignd ymm17, ymm18, ymm31, 27
evex_24544:
  {evex} valignd ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24545:
  {evex} valignd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}, 27
evex_24546:
  {evex} valignd zmm17, zmm18, zmm31, 27
evex_24547:
  {evex} valignd zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24548:
  {evex} valignd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}, 27
evex_24549:
  {evex} valignq xmm17, xmm18, xmm31, 27
evex_24550:
  {evex} valignq xmm17, xmm18, xmmword ptr [r13+r12*4+64], 27
evex_24551:
  {evex} valignq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}, 27
evex_24552:
  {evex} valignq ymm17, ymm18, ymm31, 27
evex_24553:
  {evex} valignq ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24554:
  {evex} valignq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}, 27
evex_24555:
  {evex} valignq zmm17, zmm18, zmm31, 27
evex_24556:
  {evex} valignq zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24557:
  {evex} valignq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}, 27
evex_24558:
  {evex} vpshufd xmm17, xmm31, 27
evex_24559:
  {evex} vpshufd xmm17, xmmword ptr [r13+r12*4+64], 27
evex_24560:
  {evex} vpshufd xmm17, dword ptr [r13+r12*4+64]{1to4}, 27
evex_24561:
  {evex} vpshufd ymm17, ymm31, 27
evex_24562:
  {evex} vpshufd ymm17, ymmword ptr [r13+r12*4+64], 27
evex_24563:
  {evex} vpshufd ymm17, dword ptr [r13+r12*4+64]{1to8}, 27
evex_24564:
  {evex} vpshufd zmm17, zmm31, 27
evex_24565:
  {evex} vpshufd zmm17, zmmword ptr [r13+r12*4+64], 27
evex_24566:
  {evex} vpshufd zmm17, dword ptr [r13+r12*4+64]{1to16}, 27
evex_24567:
  {evex} vpternlogd xmm17, xmm18, xmm31, 27
evex_24568:
  {evex} vpternlogd xmm17, xmm18, xmmword ptr [r13+r12*4+64], 27
evex_24569:
  {evex} vpternlogd xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}, 27
evex_24570:
  {evex} vpternlogd ymm17, ymm18, ymm31, 27
evex_24571:
  {evex} vpternlogd ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24572:
  {evex} vpternlogd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}, 27
evex_24573:
  {evex} vpternlogd zmm17, zmm18, zmm31, 27
evex_24574:
  {evex} vpternlogd zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24575:
  {evex} vpternlogd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}, 27
evex_24576:
  {evex} vpternlogq xmm17, xmm18, xmm31, 27
evex_24577:
  {evex} vpternlogq xmm17, xmm18, xmmword ptr [r13+r12*4+64], 27
evex_24578:
  {evex} vpternlogq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}, 27
evex_24579:
  {evex} vpternlogq ymm17, ymm18, ymm31, 27
evex_24580:
  {evex} vpternlogq ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24581:
  {evex} vpternlogq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}, 27
evex_24582:
  {evex} vpternlogq zmm17, zmm18, zmm31, 27
evex_24583:
  {evex} vpternlogq zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24584:
  {evex} vpternlogq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}, 27
evex_24585:
  {evex} vshuff32x4 ymm17, ymm18, ymm31, 27
evex_24586:
  {evex} vshuff32x4 ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24587:
  {evex} vshuff32x4 ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}, 27
evex_24588:
  {evex} vshuff32x4 zmm17, zmm18, zmm31, 27
evex_24589:
  {evex} vshuff32x4 zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24590:
  {evex} vshuff32x4 zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}, 27
evex_24591:
  {evex} vshuff64x2 ymm17, ymm18, ymm31, 27
evex_24592:
  {evex} vshuff64x2 ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24593:
  {evex} vshuff64x2 ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}, 27
evex_24594:
  {evex} vshuff64x2 zmm17, zmm18, zmm31, 27
evex_24595:
  {evex} vshuff64x2 zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24596:
  {evex} vshuff64x2 zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}, 27
evex_24597:
  {evex} vshufi32x4 ymm17, ymm18, ymm31, 27
evex_24598:
  {evex} vshufi32x4 ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24599:
  {evex} vshufi32x4 ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}, 27
evex_24600:
  {evex} vshufi32x4 zmm17, zmm18, zmm31, 27
evex_24601:
  {evex} vshufi32x4 zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24602:
  {evex} vshufi32x4 zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}, 27
evex_24603:
  {evex} vshufi64x2 ymm17, ymm18, ymm31, 27
evex_24604:
  {evex} vshufi64x2 ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24605:
  {evex} vshufi64x2 ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}, 27
evex_24606:
  {evex} vshufi64x2 zmm17, zmm18, zmm31, 27
evex_24607:
  {evex} vshufi64x2 zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24608:
  {evex} vshufi64x2 zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}, 27
evex_24609:
  {evex} vshufps xmm17, xmm18, xmm31, 27
evex_24610:
  {evex} vshufps xmm17, xmm18, xmmword ptr [r13+r12*4+64], 27
evex_24611:
  {evex} vshufps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}, 27
evex_24612:
  {evex} vshufps ymm17, ymm18, ymm31, 27
evex_24613:
  {evex} vshufps ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24614:
  {evex} vshufps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}, 27
evex_24615:
  {evex} vshufps zmm17, zmm18, zmm31, 27
evex_24616:
  {evex} vshufps zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24617:
  {evex} vshufps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}, 27
evex_24618:
  {evex} vshufpd xmm17, xmm18, xmm31, 27
evex_24619:
  {evex} vshufpd xmm17, xmm18, xmmword ptr [r13+r12*4+64], 27
evex_24620:
  {evex} vshufpd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}, 27
evex_24621:
  {evex} vshufpd ymm17, ymm18, ymm31, 27
evex_24622:
  {evex} vshufpd ymm17, ymm18, ymmword ptr [r13+r12*4+64], 27
evex_24623:
  {evex} vshufpd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}, 27
evex_24624:
  {evex} vshufpd zmm17, zmm18, zmm31, 27
evex_24625:
  {evex} vshufpd zmm17, zmm18, zmmword ptr [r13+r12*4+64], 27
evex_24626:
  {evex} vshufpd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}, 27
evex_24627:
  {evex} vpermq ymm17, ymm31, 27
evex_24628:
  {evex} vpermq ymm17, ymmword ptr [r13+r12*4+64], 27
evex_24629:
  {evex} vpermq ymm17, qword ptr [r13+r12*4+64]{1to4}, 27
evex_24630:
  {evex} vpermq zmm17, zmm31, 27
evex_24631:
  {evex} vpermq zmm17, zmmword ptr [r13+r12*4+64], 27
evex_24632:
  {evex} vpermq zmm17, qword ptr [r13+r12*4+64]{1to8}, 27
evex_24633:
  {evex} vpermpd ymm17, ymm31, 27
evex_24634:
  {evex} vpermpd ymm17, ymmword ptr [r13+r12*4+64], 27
evex_24635:
  {evex} vpermpd ymm17, qword ptr [r13+r12*4+64]{1to4}, 27
evex_24636:
  {evex} vpermpd zmm17, zmm31, 27
evex_24637:
  {evex} vpermpd zmm17, zmmword ptr [r13+r12*4+64], 27
evex_24638:
  {evex} vpermpd zmm17, qword ptr [r13+r12*4+64]{1to8}, 27
evex_24639:
  {evex} vpermilps xmm17, xmm31, 27
evex_24640:
  {evex} vpermilps xmm17, xmmword ptr [r13+r12*4+64], 27
evex_24641:
  {evex} vpermilps xmm17, dword ptr [r13+r12*4+64]{1to4}, 27
evex_24642:
  {evex} vpermilps ymm17, ymm31, 27
evex_24643:
  {evex} vpermilps ymm17, ymmword ptr [r13+r12*4+64], 27
evex_24644:
  {evex} vpermilps ymm17, dword ptr [r13+r12*4+64]{1to8}, 27
evex_24645:
  {evex} vpermilps zmm17, zmm31, 27
evex_24646:
  {evex} vpermilps zmm17, zmmword ptr [r13+r12*4+64], 27
evex_24647:
  {evex} vpermilps zmm17, dword ptr [r13+r12*4+64]{1to16}, 27
evex_24648:
  {evex} vpermilpd xmm17, xmm31, 27
evex_24649:
  {evex} vpermilpd xmm17, xmmword ptr [r13+r12*4+64], 27
evex_24650:
  {evex} vpermilpd xmm17, qword ptr [r13+r12*4+64]{1to2}, 27
evex_24651:
  {evex} vpermilpd ymm17, ymm31, 27
evex_24652:
  {evex} vpermilpd ymm17, ymmword ptr [r13+r12*4+64], 27
evex_24653:
  {evex} vpermilpd ymm17, qword ptr [r13+r12*4+64]{1to4}, 27
evex_24654:
  {evex} vpermilpd zmm17, zmm31, 27
evex_24655:
  {evex} vpermilpd zmm17, zmmword ptr [r13+r12*4+64], 27
evex_24656:
  {evex} vpermilpd zmm17, qword ptr [r13+r12*4+64]{1to8}, 27
evex_24657:
  {evex} valignd xmm0{k1}, xmm1, xmm2, 150
evex_24658:
  {evex} valignd xmm7{k1}, xmm8, xmm15, 150
evex_24659:
  {evex} valignd xmm16{k1}, xmm17, xmm31, 150
evex_24660:
  {evex} valignd xmm31{k1}, xmm30, xmm16, 150
evex_24661:
  {evex} valignd ymm0{k1}, ymm1, ymm2, 150
evex_24662:
  {evex} valignd ymm7{k1}, ymm8, ymm15, 150
evex_24663:
  {evex} valignd ymm16{k1}, ymm17, ymm31, 150
evex_24664:
  {evex} valignd ymm31{k1}, ymm30, ymm16, 150
evex_24665:
  {evex} valignd zmm0{k1}, zmm1, zmm2, 150
evex_24666:
  {evex} valignd zmm7{k1}, zmm8, zmm15, 150
evex_24667:
  {evex} valignd zmm16{k1}, zmm17, zmm31, 150
evex_24668:
  {evex} valignd zmm31{k1}, zmm30, zmm16, 150
evex_24669:
  {evex} valignq xmm0{k1}, xmm1, xmm2, 150
evex_24670:
  {evex} valignq xmm7{k1}, xmm8, xmm15, 150
evex_24671:
  {evex} valignq xmm16{k1}, xmm17, xmm31, 150
evex_24672:
  {evex} valignq xmm31{k1}, xmm30, xmm16, 150
evex_24673:
  {evex} valignq ymm0{k1}, ymm1, ymm2, 150
evex_24674:
  {evex} valignq ymm7{k1}, ymm8, ymm15, 150
evex_24675:
  {evex} valignq ymm16{k1}, ymm17, ymm31, 150
evex_24676:
  {evex} valignq ymm31{k1}, ymm30, ymm16, 150
evex_24677:
  {evex} valignq zmm0{k1}, zmm1, zmm2, 150
evex_24678:
  {evex} valignq zmm7{k1}, zmm8, zmm15, 150
evex_24679:
  {evex} valignq zmm16{k1}, zmm17, zmm31, 150
evex_24680:
  {evex} valignq zmm31{k1}, zmm30, zmm16, 150
evex_24681:
  {evex} vpshufd xmm0{k1}, xmm2, 150
evex_24682:
  {evex} vpshufd xmm7{k1}, xmm15, 150
evex_24683:
  {evex} vpshufd xmm16{k1}, xmm31, 150
evex_24684:
  {evex} vpshufd xmm31{k1}, xmm16, 150
evex_24685:
  {evex} vpshufd ymm0{k1}, ymm2, 150
evex_24686:
  {evex} vpshufd ymm7{k1}, ymm15, 150
evex_24687:
  {evex} vpshufd ymm16{k1}, ymm31, 150
evex_24688:
  {evex} vpshufd ymm31{k1}, ymm16, 150
evex_24689:
  {evex} vpshufd zmm0{k1}, zmm2, 150
evex_24690:
  {evex} vpshufd zmm7{k1}, zmm15, 150
evex_24691:
  {evex} vpshufd zmm16{k1}, zmm31, 150
evex_24692:
  {evex} vpshufd zmm31{k1}, zmm16, 150
evex_24693:
  {evex} vpternlogd xmm0{k1}, xmm1, xmm2, 150
evex_24694:
  {evex} vpternlogd xmm7{k1}, xmm8, xmm15, 150
evex_24695:
  {evex} vpternlogd xmm16{k1}, xmm17, xmm31, 150
evex_24696:
  {evex} vpternlogd xmm31{k1}, xmm30, xmm16, 150
evex_24697:
  {evex} vpternlogd ymm0{k1}, ymm1, ymm2, 150
evex_24698:
  {evex} vpternlogd ymm7{k1}, ymm8, ymm15, 150
evex_24699:
  {evex} vpternlogd ymm16{k1}, ymm17, ymm31, 150
evex_24700:
  {evex} vpternlogd ymm31{k1}, ymm30, ymm16, 150
evex_24701:
  {evex} vpternlogd zmm0{k1}, zmm1, zmm2, 150
evex_24702:
  {evex} vpternlogd zmm7{k1}, zmm8, zmm15, 150
evex_24703:
  {evex} vpternlogd zmm16{k1}, zmm17, zmm31, 150
evex_24704:
  {evex} vpternlogd zmm31{k1}, zmm30, zmm16, 150
evex_24705:
  {evex} vpternlogq xmm0{k1}, xmm1, xmm2, 150
evex_24706:
  {evex} vpternlogq xmm7{k1}, xmm8, xmm15, 150
evex_24707:
  {evex} vpternlogq xmm16{k1}, xmm17, xmm31, 150
evex_24708:
  {evex} vpternlogq xmm31{k1}, xmm30, xmm16, 150
evex_24709:
  {evex} vpternlogq ymm0{k1}, ymm1, ymm2, 150
evex_24710:
  {evex} vpternlogq ymm7{k1}, ymm8, ymm15, 150
evex_24711:
  {evex} vpternlogq ymm16{k1}, ymm17, ymm31, 150
evex_24712:
  {evex} vpternlogq ymm31{k1}, ymm30, ymm16, 150
evex_24713:
  {evex} vpternlogq zmm0{k1}, zmm1, zmm2, 150
evex_24714:
  {evex} vpternlogq zmm7{k1}, zmm8, zmm15, 150
evex_24715:
  {evex} vpternlogq zmm16{k1}, zmm17, zmm31, 150
evex_24716:
  {evex} vpternlogq zmm31{k1}, zmm30, zmm16, 150
evex_24717:
  {evex} vshuff32x4 ymm0{k1}, ymm1, ymm2, 150
evex_24718:
  {evex} vshuff32x4 ymm7{k1}, ymm8, ymm15, 150
evex_24719:
  {evex} vshuff32x4 ymm16{k1}, ymm17, ymm31, 150
evex_24720:
  {evex} vshuff32x4 ymm31{k1}, ymm30, ymm16, 150
evex_24721:
  {evex} vshuff32x4 zmm0{k1}, zmm1, zmm2, 150
evex_24722:
  {evex} vshuff32x4 zmm7{k1}, zmm8, zmm15, 150
evex_24723:
  {evex} vshuff32x4 zmm16{k1}, zmm17, zmm31, 150
evex_24724:
  {evex} vshuff32x4 zmm31{k1}, zmm30, zmm16, 150
evex_24725:
  {evex} vshuff64x2 ymm0{k1}, ymm1, ymm2, 150
evex_24726:
  {evex} vshuff64x2 ymm7{k1}, ymm8, ymm15, 150
evex_24727:
  {evex} vshuff64x2 ymm16{k1}, ymm17, ymm31, 150
evex_24728:
  {evex} vshuff64x2 ymm31{k1}, ymm30, ymm16, 150
evex_24729:
  {evex} vshuff64x2 zmm0{k1}, zmm1, zmm2, 150
evex_24730:
  {evex} vshuff64x2 zmm7{k1}, zmm8, zmm15, 150
evex_24731:
  {evex} vshuff64x2 zmm16{k1}, zmm17, zmm31, 150
evex_24732:
  {evex} vshuff64x2 zmm31{k1}, zmm30, zmm16, 150
evex_24733:
  {evex} vshufi32x4 ymm0{k1}, ymm1, ymm2, 150
evex_24734:
  {evex} vshufi32x4 ymm7{k1}, ymm8, ymm15, 150
evex_24735:
  {evex} vshufi32x4 ymm16{k1}, ymm17, ymm31, 150
evex_24736:
  {evex} vshufi32x4 ymm31{k1}, ymm30, ymm16, 150
evex_24737:
  {evex} vshufi32x4 zmm0{k1}, zmm1, zmm2, 150
evex_24738:
  {evex} vshufi32x4 zmm7{k1}, zmm8, zmm15, 150
evex_24739:
  {evex} vshufi32x4 zmm16{k1}, zmm17, zmm31, 150
evex_24740:
  {evex} vshufi32x4 zmm31{k1}, zmm30, zmm16, 150
evex_24741:
  {evex} vshufi64x2 ymm0{k1}, ymm1, ymm2, 150
evex_24742:
  {evex} vshufi64x2 ymm7{k1}, ymm8, ymm15, 150
evex_24743:
  {evex} vshufi64x2 ymm16{k1}, ymm17, ymm31, 150
evex_24744:
  {evex} vshufi64x2 ymm31{k1}, ymm30, ymm16, 150
evex_24745:
  {evex} vshufi64x2 zmm0{k1}, zmm1, zmm2, 150
evex_24746:
  {evex} vshufi64x2 zmm7{k1}, zmm8, zmm15, 150
evex_24747:
  {evex} vshufi64x2 zmm16{k1}, zmm17, zmm31, 150
evex_24748:
  {evex} vshufi64x2 zmm31{k1}, zmm30, zmm16, 150
evex_24749:
  {evex} vshufps xmm0{k1}, xmm1, xmm2, 150
evex_24750:
  {evex} vshufps xmm7{k1}, xmm8, xmm15, 150
evex_24751:
  {evex} vshufps xmm16{k1}, xmm17, xmm31, 150
evex_24752:
  {evex} vshufps xmm31{k1}, xmm30, xmm16, 150
evex_24753:
  {evex} vshufps ymm0{k1}, ymm1, ymm2, 150
evex_24754:
  {evex} vshufps ymm7{k1}, ymm8, ymm15, 150
evex_24755:
  {evex} vshufps ymm16{k1}, ymm17, ymm31, 150
evex_24756:
  {evex} vshufps ymm31{k1}, ymm30, ymm16, 150
evex_24757:
  {evex} vshufps zmm0{k1}, zmm1, zmm2, 150
evex_24758:
  {evex} vshufps zmm7{k1}, zmm8, zmm15, 150
evex_24759:
  {evex} vshufps zmm16{k1}, zmm17, zmm31, 150
evex_24760:
  {evex} vshufps zmm31{k1}, zmm30, zmm16, 150
evex_24761:
  {evex} vshufpd xmm0{k1}, xmm1, xmm2, 150
evex_24762:
  {evex} vshufpd xmm7{k1}, xmm8, xmm15, 150
evex_24763:
  {evex} vshufpd xmm16{k1}, xmm17, xmm31, 150
evex_24764:
  {evex} vshufpd xmm31{k1}, xmm30, xmm16, 150
evex_24765:
  {evex} vshufpd ymm0{k1}, ymm1, ymm2, 150
evex_24766:
  {evex} vshufpd ymm7{k1}, ymm8, ymm15, 150
evex_24767:
  {evex} vshufpd ymm16{k1}, ymm17, ymm31, 150
evex_24768:
  {evex} vshufpd ymm31{k1}, ymm30, ymm16, 150
evex_24769:
  {evex} vshufpd zmm0{k1}, zmm1, zmm2, 150
evex_24770:
  {evex} vshufpd zmm7{k1}, zmm8, zmm15, 150
evex_24771:
  {evex} vshufpd zmm16{k1}, zmm17, zmm31, 150
evex_24772:
  {evex} vshufpd zmm31{k1}, zmm30, zmm16, 150
evex_24773:
  {evex} vpermq ymm0{k1}, ymm2, 150
evex_24774:
  {evex} vpermq ymm7{k1}, ymm15, 150
evex_24775:
  {evex} vpermq ymm16{k1}, ymm31, 150
evex_24776:
  {evex} vpermq ymm31{k1}, ymm16, 150
evex_24777:
  {evex} vpermq zmm0{k1}, zmm2, 150
evex_24778:
  {evex} vpermq zmm7{k1}, zmm15, 150
evex_24779:
  {evex} vpermq zmm16{k1}, zmm31, 150
evex_24780:
  {evex} vpermq zmm31{k1}, zmm16, 150
evex_24781:
  {evex} vpermpd ymm0{k1}, ymm2, 150
evex_24782:
  {evex} vpermpd ymm7{k1}, ymm15, 150
evex_24783:
  {evex} vpermpd ymm16{k1}, ymm31, 150
evex_24784:
  {evex} vpermpd ymm31{k1}, ymm16, 150
evex_24785:
  {evex} vpermpd zmm0{k1}, zmm2, 150
evex_24786:
  {evex} vpermpd zmm7{k1}, zmm15, 150
evex_24787:
  {evex} vpermpd zmm16{k1}, zmm31, 150
evex_24788:
  {evex} vpermpd zmm31{k1}, zmm16, 150
evex_24789:
  {evex} vpermilps xmm0{k1}, xmm2, 150
evex_24790:
  {evex} vpermilps xmm7{k1}, xmm15, 150
evex_24791:
  {evex} vpermilps xmm16{k1}, xmm31, 150
evex_24792:
  {evex} vpermilps xmm31{k1}, xmm16, 150
evex_24793:
  {evex} vpermilps ymm0{k1}, ymm2, 150
evex_24794:
  {evex} vpermilps ymm7{k1}, ymm15, 150
evex_24795:
  {evex} vpermilps ymm16{k1}, ymm31, 150
evex_24796:
  {evex} vpermilps ymm31{k1}, ymm16, 150
evex_24797:
  {evex} vpermilps zmm0{k1}, zmm2, 150
evex_24798:
  {evex} vpermilps zmm7{k1}, zmm15, 150
evex_24799:
  {evex} vpermilps zmm16{k1}, zmm31, 150
evex_24800:
  {evex} vpermilps zmm31{k1}, zmm16, 150
evex_24801:
  {evex} vpermilpd xmm0{k1}, xmm2, 150
evex_24802:
  {evex} vpermilpd xmm7{k1}, xmm15, 150
evex_24803:
  {evex} vpermilpd xmm16{k1}, xmm31, 150
evex_24804:
  {evex} vpermilpd xmm31{k1}, xmm16, 150
evex_24805:
  {evex} vpermilpd ymm0{k1}, ymm2, 150
evex_24806:
  {evex} vpermilpd ymm7{k1}, ymm15, 150
evex_24807:
  {evex} vpermilpd ymm16{k1}, ymm31, 150
evex_24808:
  {evex} vpermilpd ymm31{k1}, ymm16, 150
evex_24809:
  {evex} vpermilpd zmm0{k1}, zmm2, 150
evex_24810:
  {evex} vpermilpd zmm7{k1}, zmm15, 150
evex_24811:
  {evex} vpermilpd zmm16{k1}, zmm31, 150
evex_24812:
  {evex} vpermilpd zmm31{k1}, zmm16, 150
evex_24813:
  {evex} valignd xmm17, xmm18, xmm31, 228
evex_24814:
  {evex} valignd xmm17{k1}, xmm18, xmm31, 228
evex_24815:
  {evex} valignd xmm17{k7}, xmm18, xmm31, 228
evex_24816:
  {evex} valignd xmm17{k1}{z}, xmm18, xmm31, 228
evex_24817:
  {evex} valignd xmm17{k7}{z}, xmm18, xmm31, 228
evex_24818:
  {evex} valignd ymm17, ymm18, ymm31, 228
evex_24819:
  {evex} valignd ymm17{k1}, ymm18, ymm31, 228
evex_24820:
  {evex} valignd ymm17{k7}, ymm18, ymm31, 228
evex_24821:
  {evex} valignd ymm17{k1}{z}, ymm18, ymm31, 228
evex_24822:
  {evex} valignd ymm17{k7}{z}, ymm18, ymm31, 228
evex_24823:
  {evex} valignd zmm17, zmm18, zmm31, 228
evex_24824:
  {evex} valignd zmm17{k1}, zmm18, zmm31, 228
evex_24825:
  {evex} valignd zmm17{k7}, zmm18, zmm31, 228
evex_24826:
  {evex} valignd zmm17{k1}{z}, zmm18, zmm31, 228
evex_24827:
  {evex} valignd zmm17{k7}{z}, zmm18, zmm31, 228
evex_24828:
  {evex} valignq xmm17, xmm18, xmm31, 228
evex_24829:
  {evex} valignq xmm17{k1}, xmm18, xmm31, 228
evex_24830:
  {evex} valignq xmm17{k7}, xmm18, xmm31, 228
evex_24831:
  {evex} valignq xmm17{k1}{z}, xmm18, xmm31, 228
evex_24832:
  {evex} valignq xmm17{k7}{z}, xmm18, xmm31, 228
evex_24833:
  {evex} valignq ymm17, ymm18, ymm31, 228
evex_24834:
  {evex} valignq ymm17{k1}, ymm18, ymm31, 228
evex_24835:
  {evex} valignq ymm17{k7}, ymm18, ymm31, 228
evex_24836:
  {evex} valignq ymm17{k1}{z}, ymm18, ymm31, 228
evex_24837:
  {evex} valignq ymm17{k7}{z}, ymm18, ymm31, 228
evex_24838:
  {evex} valignq zmm17, zmm18, zmm31, 228
evex_24839:
  {evex} valignq zmm17{k1}, zmm18, zmm31, 228
evex_24840:
  {evex} valignq zmm17{k7}, zmm18, zmm31, 228
evex_24841:
  {evex} valignq zmm17{k1}{z}, zmm18, zmm31, 228
evex_24842:
  {evex} valignq zmm17{k7}{z}, zmm18, zmm31, 228
evex_24843:
  {evex} vpshufd xmm17, xmm31, 228
evex_24844:
  {evex} vpshufd xmm17{k1}, xmm31, 228
evex_24845:
  {evex} vpshufd xmm17{k7}, xmm31, 228
evex_24846:
  {evex} vpshufd xmm17{k1}{z}, xmm31, 228
evex_24847:
  {evex} vpshufd xmm17{k7}{z}, xmm31, 228
evex_24848:
  {evex} vpshufd ymm17, ymm31, 228
evex_24849:
  {evex} vpshufd ymm17{k1}, ymm31, 228
evex_24850:
  {evex} vpshufd ymm17{k7}, ymm31, 228
evex_24851:
  {evex} vpshufd ymm17{k1}{z}, ymm31, 228
evex_24852:
  {evex} vpshufd ymm17{k7}{z}, ymm31, 228
evex_24853:
  {evex} vpshufd zmm17, zmm31, 228
evex_24854:
  {evex} vpshufd zmm17{k1}, zmm31, 228
evex_24855:
  {evex} vpshufd zmm17{k7}, zmm31, 228
evex_24856:
  {evex} vpshufd zmm17{k1}{z}, zmm31, 228
evex_24857:
  {evex} vpshufd zmm17{k7}{z}, zmm31, 228
evex_24858:
  {evex} vpternlogd xmm17, xmm18, xmm31, 228
evex_24859:
  {evex} vpternlogd xmm17{k1}, xmm18, xmm31, 228
evex_24860:
  {evex} vpternlogd xmm17{k7}, xmm18, xmm31, 228
evex_24861:
  {evex} vpternlogd xmm17{k1}{z}, xmm18, xmm31, 228
evex_24862:
  {evex} vpternlogd xmm17{k7}{z}, xmm18, xmm31, 228
evex_24863:
  {evex} vpternlogd ymm17, ymm18, ymm31, 228
evex_24864:
  {evex} vpternlogd ymm17{k1}, ymm18, ymm31, 228
evex_24865:
  {evex} vpternlogd ymm17{k7}, ymm18, ymm31, 228
evex_24866:
  {evex} vpternlogd ymm17{k1}{z}, ymm18, ymm31, 228
evex_24867:
  {evex} vpternlogd ymm17{k7}{z}, ymm18, ymm31, 228
evex_24868:
  {evex} vpternlogd zmm17, zmm18, zmm31, 228
evex_24869:
  {evex} vpternlogd zmm17{k1}, zmm18, zmm31, 228
evex_24870:
  {evex} vpternlogd zmm17{k7}, zmm18, zmm31, 228
evex_24871:
  {evex} vpternlogd zmm17{k1}{z}, zmm18, zmm31, 228
evex_24872:
  {evex} vpternlogd zmm17{k7}{z}, zmm18, zmm31, 228
evex_24873:
  {evex} vpternlogq xmm17, xmm18, xmm31, 228
evex_24874:
  {evex} vpternlogq xmm17{k1}, xmm18, xmm31, 228
evex_24875:
  {evex} vpternlogq xmm17{k7}, xmm18, xmm31, 228
evex_24876:
  {evex} vpternlogq xmm17{k1}{z}, xmm18, xmm31, 228
evex_24877:
  {evex} vpternlogq xmm17{k7}{z}, xmm18, xmm31, 228
evex_24878:
  {evex} vpternlogq ymm17, ymm18, ymm31, 228
evex_24879:
  {evex} vpternlogq ymm17{k1}, ymm18, ymm31, 228
evex_24880:
  {evex} vpternlogq ymm17{k7}, ymm18, ymm31, 228
evex_24881:
  {evex} vpternlogq ymm17{k1}{z}, ymm18, ymm31, 228
evex_24882:
  {evex} vpternlogq ymm17{k7}{z}, ymm18, ymm31, 228
evex_24883:
  {evex} vpternlogq zmm17, zmm18, zmm31, 228
evex_24884:
  {evex} vpternlogq zmm17{k1}, zmm18, zmm31, 228
evex_24885:
  {evex} vpternlogq zmm17{k7}, zmm18, zmm31, 228
evex_24886:
  {evex} vpternlogq zmm17{k1}{z}, zmm18, zmm31, 228
evex_24887:
  {evex} vpternlogq zmm17{k7}{z}, zmm18, zmm31, 228
evex_24888:
  {evex} vshuff32x4 ymm17, ymm18, ymm31, 228
evex_24889:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymm31, 228
evex_24890:
  {evex} vshuff32x4 ymm17{k7}, ymm18, ymm31, 228
evex_24891:
  {evex} vshuff32x4 ymm17{k1}{z}, ymm18, ymm31, 228
evex_24892:
  {evex} vshuff32x4 ymm17{k7}{z}, ymm18, ymm31, 228
evex_24893:
  {evex} vshuff32x4 zmm17, zmm18, zmm31, 228
evex_24894:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmm31, 228
evex_24895:
  {evex} vshuff32x4 zmm17{k7}, zmm18, zmm31, 228
evex_24896:
  {evex} vshuff32x4 zmm17{k1}{z}, zmm18, zmm31, 228
evex_24897:
  {evex} vshuff32x4 zmm17{k7}{z}, zmm18, zmm31, 228
evex_24898:
  {evex} vshuff64x2 ymm17, ymm18, ymm31, 228
evex_24899:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymm31, 228
evex_24900:
  {evex} vshuff64x2 ymm17{k7}, ymm18, ymm31, 228
evex_24901:
  {evex} vshuff64x2 ymm17{k1}{z}, ymm18, ymm31, 228
evex_24902:
  {evex} vshuff64x2 ymm17{k7}{z}, ymm18, ymm31, 228
evex_24903:
  {evex} vshuff64x2 zmm17, zmm18, zmm31, 228
evex_24904:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmm31, 228
evex_24905:
  {evex} vshuff64x2 zmm17{k7}, zmm18, zmm31, 228
evex_24906:
  {evex} vshuff64x2 zmm17{k1}{z}, zmm18, zmm31, 228
evex_24907:
  {evex} vshuff64x2 zmm17{k7}{z}, zmm18, zmm31, 228
evex_24908:
  {evex} vshufi32x4 ymm17, ymm18, ymm31, 228
evex_24909:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymm31, 228
evex_24910:
  {evex} vshufi32x4 ymm17{k7}, ymm18, ymm31, 228
evex_24911:
  {evex} vshufi32x4 ymm17{k1}{z}, ymm18, ymm31, 228
evex_24912:
  {evex} vshufi32x4 ymm17{k7}{z}, ymm18, ymm31, 228
evex_24913:
  {evex} vshufi32x4 zmm17, zmm18, zmm31, 228
evex_24914:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmm31, 228
evex_24915:
  {evex} vshufi32x4 zmm17{k7}, zmm18, zmm31, 228
evex_24916:
  {evex} vshufi32x4 zmm17{k1}{z}, zmm18, zmm31, 228
evex_24917:
  {evex} vshufi32x4 zmm17{k7}{z}, zmm18, zmm31, 228
evex_24918:
  {evex} vshufi64x2 ymm17, ymm18, ymm31, 228
evex_24919:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymm31, 228
evex_24920:
  {evex} vshufi64x2 ymm17{k7}, ymm18, ymm31, 228
evex_24921:
  {evex} vshufi64x2 ymm17{k1}{z}, ymm18, ymm31, 228
evex_24922:
  {evex} vshufi64x2 ymm17{k7}{z}, ymm18, ymm31, 228
evex_24923:
  {evex} vshufi64x2 zmm17, zmm18, zmm31, 228
evex_24924:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmm31, 228
evex_24925:
  {evex} vshufi64x2 zmm17{k7}, zmm18, zmm31, 228
evex_24926:
  {evex} vshufi64x2 zmm17{k1}{z}, zmm18, zmm31, 228
evex_24927:
  {evex} vshufi64x2 zmm17{k7}{z}, zmm18, zmm31, 228
evex_24928:
  {evex} vshufps xmm17, xmm18, xmm31, 228
evex_24929:
  {evex} vshufps xmm17{k1}, xmm18, xmm31, 228
evex_24930:
  {evex} vshufps xmm17{k7}, xmm18, xmm31, 228
evex_24931:
  {evex} vshufps xmm17{k1}{z}, xmm18, xmm31, 228
evex_24932:
  {evex} vshufps xmm17{k7}{z}, xmm18, xmm31, 228
evex_24933:
  {evex} vshufps ymm17, ymm18, ymm31, 228
evex_24934:
  {evex} vshufps ymm17{k1}, ymm18, ymm31, 228
evex_24935:
  {evex} vshufps ymm17{k7}, ymm18, ymm31, 228
evex_24936:
  {evex} vshufps ymm17{k1}{z}, ymm18, ymm31, 228
evex_24937:
  {evex} vshufps ymm17{k7}{z}, ymm18, ymm31, 228
evex_24938:
  {evex} vshufps zmm17, zmm18, zmm31, 228
evex_24939:
  {evex} vshufps zmm17{k1}, zmm18, zmm31, 228
evex_24940:
  {evex} vshufps zmm17{k7}, zmm18, zmm31, 228
evex_24941:
  {evex} vshufps zmm17{k1}{z}, zmm18, zmm31, 228
evex_24942:
  {evex} vshufps zmm17{k7}{z}, zmm18, zmm31, 228
evex_24943:
  {evex} vshufpd xmm17, xmm18, xmm31, 228
evex_24944:
  {evex} vshufpd xmm17{k1}, xmm18, xmm31, 228
evex_24945:
  {evex} vshufpd xmm17{k7}, xmm18, xmm31, 228
evex_24946:
  {evex} vshufpd xmm17{k1}{z}, xmm18, xmm31, 228
evex_24947:
  {evex} vshufpd xmm17{k7}{z}, xmm18, xmm31, 228
evex_24948:
  {evex} vshufpd ymm17, ymm18, ymm31, 228
evex_24949:
  {evex} vshufpd ymm17{k1}, ymm18, ymm31, 228
evex_24950:
  {evex} vshufpd ymm17{k7}, ymm18, ymm31, 228
evex_24951:
  {evex} vshufpd ymm17{k1}{z}, ymm18, ymm31, 228
evex_24952:
  {evex} vshufpd ymm17{k7}{z}, ymm18, ymm31, 228
evex_24953:
  {evex} vshufpd zmm17, zmm18, zmm31, 228
evex_24954:
  {evex} vshufpd zmm17{k1}, zmm18, zmm31, 228
evex_24955:
  {evex} vshufpd zmm17{k7}, zmm18, zmm31, 228
evex_24956:
  {evex} vshufpd zmm17{k1}{z}, zmm18, zmm31, 228
evex_24957:
  {evex} vshufpd zmm17{k7}{z}, zmm18, zmm31, 228
evex_24958:
  {evex} vpermq ymm17, ymm31, 228
evex_24959:
  {evex} vpermq ymm17{k1}, ymm31, 228
evex_24960:
  {evex} vpermq ymm17{k7}, ymm31, 228
evex_24961:
  {evex} vpermq ymm17{k1}{z}, ymm31, 228
evex_24962:
  {evex} vpermq ymm17{k7}{z}, ymm31, 228
evex_24963:
  {evex} vpermq zmm17, zmm31, 228
evex_24964:
  {evex} vpermq zmm17{k1}, zmm31, 228
evex_24965:
  {evex} vpermq zmm17{k7}, zmm31, 228
evex_24966:
  {evex} vpermq zmm17{k1}{z}, zmm31, 228
evex_24967:
  {evex} vpermq zmm17{k7}{z}, zmm31, 228
evex_24968:
  {evex} vpermpd ymm17, ymm31, 228
evex_24969:
  {evex} vpermpd ymm17{k1}, ymm31, 228
evex_24970:
  {evex} vpermpd ymm17{k7}, ymm31, 228
evex_24971:
  {evex} vpermpd ymm17{k1}{z}, ymm31, 228
evex_24972:
  {evex} vpermpd ymm17{k7}{z}, ymm31, 228
evex_24973:
  {evex} vpermpd zmm17, zmm31, 228
evex_24974:
  {evex} vpermpd zmm17{k1}, zmm31, 228
evex_24975:
  {evex} vpermpd zmm17{k7}, zmm31, 228
evex_24976:
  {evex} vpermpd zmm17{k1}{z}, zmm31, 228
evex_24977:
  {evex} vpermpd zmm17{k7}{z}, zmm31, 228
evex_24978:
  {evex} vpermilps xmm17, xmm31, 228
evex_24979:
  {evex} vpermilps xmm17{k1}, xmm31, 228
evex_24980:
  {evex} vpermilps xmm17{k7}, xmm31, 228
evex_24981:
  {evex} vpermilps xmm17{k1}{z}, xmm31, 228
evex_24982:
  {evex} vpermilps xmm17{k7}{z}, xmm31, 228
evex_24983:
  {evex} vpermilps ymm17, ymm31, 228
evex_24984:
  {evex} vpermilps ymm17{k1}, ymm31, 228
evex_24985:
  {evex} vpermilps ymm17{k7}, ymm31, 228
evex_24986:
  {evex} vpermilps ymm17{k1}{z}, ymm31, 228
evex_24987:
  {evex} vpermilps ymm17{k7}{z}, ymm31, 228
evex_24988:
  {evex} vpermilps zmm17, zmm31, 228
evex_24989:
  {evex} vpermilps zmm17{k1}, zmm31, 228
evex_24990:
  {evex} vpermilps zmm17{k7}, zmm31, 228
evex_24991:
  {evex} vpermilps zmm17{k1}{z}, zmm31, 228
evex_24992:
  {evex} vpermilps zmm17{k7}{z}, zmm31, 228
evex_24993:
  {evex} vpermilpd xmm17, xmm31, 228
evex_24994:
  {evex} vpermilpd xmm17{k1}, xmm31, 228
evex_24995:
  {evex} vpermilpd xmm17{k7}, xmm31, 228
evex_24996:
  {evex} vpermilpd xmm17{k1}{z}, xmm31, 228
evex_24997:
  {evex} vpermilpd xmm17{k7}{z}, xmm31, 228
evex_24998:
  {evex} vpermilpd ymm17, ymm31, 228
evex_24999:
  {evex} vpermilpd ymm17{k1}, ymm31, 228
evex_25000:
  {evex} vpermilpd ymm17{k7}, ymm31, 228
evex_25001:
  {evex} vpermilpd ymm17{k1}{z}, ymm31, 228
evex_25002:
  {evex} vpermilpd ymm17{k7}{z}, ymm31, 228
evex_25003:
  {evex} vpermilpd zmm17, zmm31, 228
evex_25004:
  {evex} vpermilpd zmm17{k1}, zmm31, 228
evex_25005:
  {evex} vpermilpd zmm17{k7}, zmm31, 228
evex_25006:
  {evex} vpermilpd zmm17{k1}{z}, zmm31, 228
evex_25007:
  {evex} vpermilpd zmm17{k7}{z}, zmm31, 228
evex_25008:
  {evex} valignd xmm17{k1}, xmm18, xmmword ptr [r13+2032], 57
evex_25009:
  {evex} valignd xmm17{k1}, xmm18, xmmword ptr [r13+2048], 57
evex_25010:
  {evex} valignd xmm17{k1}, xmm18, xmmword ptr [r13-2048], 57
evex_25011:
  {evex} valignd xmm17{k1}, xmm18, xmmword ptr [r13-2064], 57
evex_25012:
  {evex} valignd xmm17{k1}, xmm18, dword ptr [r13+508]{1to4}, 57
evex_25013:
  {evex} valignd xmm17{k1}, xmm18, dword ptr [r13+512]{1to4}, 57
evex_25014:
  {evex} valignd xmm17{k1}, xmm18, dword ptr [r13-512]{1to4}, 57
evex_25015:
  {evex} valignd xmm17{k1}, xmm18, dword ptr [r13-516]{1to4}, 57
evex_25016:
  {evex} valignd ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25017:
  {evex} valignd ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25018:
  {evex} valignd ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25019:
  {evex} valignd ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25020:
  {evex} valignd ymm17{k1}, ymm18, dword ptr [r13+508]{1to8}, 57
evex_25021:
  {evex} valignd ymm17{k1}, ymm18, dword ptr [r13+512]{1to8}, 57
evex_25022:
  {evex} valignd ymm17{k1}, ymm18, dword ptr [r13-512]{1to8}, 57
evex_25023:
  {evex} valignd ymm17{k1}, ymm18, dword ptr [r13-516]{1to8}, 57
evex_25024:
  {evex} valignd zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25025:
  {evex} valignd zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25026:
  {evex} valignd zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25027:
  {evex} valignd zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25028:
  {evex} valignd zmm17{k1}, zmm18, dword ptr [r13+508]{1to16}, 57
evex_25029:
  {evex} valignd zmm17{k1}, zmm18, dword ptr [r13+512]{1to16}, 57
evex_25030:
  {evex} valignd zmm17{k1}, zmm18, dword ptr [r13-512]{1to16}, 57
evex_25031:
  {evex} valignd zmm17{k1}, zmm18, dword ptr [r13-516]{1to16}, 57
evex_25032:
  {evex} valignq xmm17{k1}, xmm18, xmmword ptr [r13+2032], 57
evex_25033:
  {evex} valignq xmm17{k1}, xmm18, xmmword ptr [r13+2048], 57
evex_25034:
  {evex} valignq xmm17{k1}, xmm18, xmmword ptr [r13-2048], 57
evex_25035:
  {evex} valignq xmm17{k1}, xmm18, xmmword ptr [r13-2064], 57
evex_25036:
  {evex} valignq xmm17{k1}, xmm18, qword ptr [r13+1016]{1to2}, 57
evex_25037:
  {evex} valignq xmm17{k1}, xmm18, qword ptr [r13+1024]{1to2}, 57
evex_25038:
  {evex} valignq xmm17{k1}, xmm18, qword ptr [r13-1024]{1to2}, 57
evex_25039:
  {evex} valignq xmm17{k1}, xmm18, qword ptr [r13-1032]{1to2}, 57
evex_25040:
  {evex} valignq ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25041:
  {evex} valignq ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25042:
  {evex} valignq ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25043:
  {evex} valignq ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25044:
  {evex} valignq ymm17{k1}, ymm18, qword ptr [r13+1016]{1to4}, 57
evex_25045:
  {evex} valignq ymm17{k1}, ymm18, qword ptr [r13+1024]{1to4}, 57
evex_25046:
  {evex} valignq ymm17{k1}, ymm18, qword ptr [r13-1024]{1to4}, 57
evex_25047:
  {evex} valignq ymm17{k1}, ymm18, qword ptr [r13-1032]{1to4}, 57
evex_25048:
  {evex} valignq zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25049:
  {evex} valignq zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25050:
  {evex} valignq zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25051:
  {evex} valignq zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25052:
  {evex} valignq zmm17{k1}, zmm18, qword ptr [r13+1016]{1to8}, 57
evex_25053:
  {evex} valignq zmm17{k1}, zmm18, qword ptr [r13+1024]{1to8}, 57
evex_25054:
  {evex} valignq zmm17{k1}, zmm18, qword ptr [r13-1024]{1to8}, 57
evex_25055:
  {evex} valignq zmm17{k1}, zmm18, qword ptr [r13-1032]{1to8}, 57
evex_25056:
  {evex} vpshufd xmm17{k1}, xmmword ptr [r13+2032], 57
evex_25057:
  {evex} vpshufd xmm17{k1}, xmmword ptr [r13+2048], 57
evex_25058:
  {evex} vpshufd xmm17{k1}, xmmword ptr [r13-2048], 57
evex_25059:
  {evex} vpshufd xmm17{k1}, xmmword ptr [r13-2064], 57
evex_25060:
  {evex} vpshufd xmm17{k1}, dword ptr [r13+508]{1to4}, 57
evex_25061:
  {evex} vpshufd xmm17{k1}, dword ptr [r13+512]{1to4}, 57
evex_25062:
  {evex} vpshufd xmm17{k1}, dword ptr [r13-512]{1to4}, 57
evex_25063:
  {evex} vpshufd xmm17{k1}, dword ptr [r13-516]{1to4}, 57
evex_25064:
  {evex} vpshufd ymm17{k1}, ymmword ptr [r13+4064], 57
evex_25065:
  {evex} vpshufd ymm17{k1}, ymmword ptr [r13+4096], 57
evex_25066:
  {evex} vpshufd ymm17{k1}, ymmword ptr [r13-4096], 57
evex_25067:
  {evex} vpshufd ymm17{k1}, ymmword ptr [r13-4128], 57
evex_25068:
  {evex} vpshufd ymm17{k1}, dword ptr [r13+508]{1to8}, 57
evex_25069:
  {evex} vpshufd ymm17{k1}, dword ptr [r13+512]{1to8}, 57
evex_25070:
  {evex} vpshufd ymm17{k1}, dword ptr [r13-512]{1to8}, 57
evex_25071:
  {evex} vpshufd ymm17{k1}, dword ptr [r13-516]{1to8}, 57
evex_25072:
  {evex} vpshufd zmm17{k1}, zmmword ptr [r13+8128], 57
evex_25073:
  {evex} vpshufd zmm17{k1}, zmmword ptr [r13+8192], 57
evex_25074:
  {evex} vpshufd zmm17{k1}, zmmword ptr [r13-8192], 57
evex_25075:
  {evex} vpshufd zmm17{k1}, zmmword ptr [r13-8256], 57
evex_25076:
  {evex} vpshufd zmm17{k1}, dword ptr [r13+508]{1to16}, 57
evex_25077:
  {evex} vpshufd zmm17{k1}, dword ptr [r13+512]{1to16}, 57
evex_25078:
  {evex} vpshufd zmm17{k1}, dword ptr [r13-512]{1to16}, 57
evex_25079:
  {evex} vpshufd zmm17{k1}, dword ptr [r13-516]{1to16}, 57
evex_25080:
  {evex} vpternlogd xmm17{k1}, xmm18, xmmword ptr [r13+2032], 57
evex_25081:
  {evex} vpternlogd xmm17{k1}, xmm18, xmmword ptr [r13+2048], 57
evex_25082:
  {evex} vpternlogd xmm17{k1}, xmm18, xmmword ptr [r13-2048], 57
evex_25083:
  {evex} vpternlogd xmm17{k1}, xmm18, xmmword ptr [r13-2064], 57
evex_25084:
  {evex} vpternlogd xmm17{k1}, xmm18, dword ptr [r13+508]{1to4}, 57
evex_25085:
  {evex} vpternlogd xmm17{k1}, xmm18, dword ptr [r13+512]{1to4}, 57
evex_25086:
  {evex} vpternlogd xmm17{k1}, xmm18, dword ptr [r13-512]{1to4}, 57
evex_25087:
  {evex} vpternlogd xmm17{k1}, xmm18, dword ptr [r13-516]{1to4}, 57
evex_25088:
  {evex} vpternlogd ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25089:
  {evex} vpternlogd ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25090:
  {evex} vpternlogd ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25091:
  {evex} vpternlogd ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25092:
  {evex} vpternlogd ymm17{k1}, ymm18, dword ptr [r13+508]{1to8}, 57
evex_25093:
  {evex} vpternlogd ymm17{k1}, ymm18, dword ptr [r13+512]{1to8}, 57
evex_25094:
  {evex} vpternlogd ymm17{k1}, ymm18, dword ptr [r13-512]{1to8}, 57
evex_25095:
  {evex} vpternlogd ymm17{k1}, ymm18, dword ptr [r13-516]{1to8}, 57
evex_25096:
  {evex} vpternlogd zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25097:
  {evex} vpternlogd zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25098:
  {evex} vpternlogd zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25099:
  {evex} vpternlogd zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25100:
  {evex} vpternlogd zmm17{k1}, zmm18, dword ptr [r13+508]{1to16}, 57
evex_25101:
  {evex} vpternlogd zmm17{k1}, zmm18, dword ptr [r13+512]{1to16}, 57
evex_25102:
  {evex} vpternlogd zmm17{k1}, zmm18, dword ptr [r13-512]{1to16}, 57
evex_25103:
  {evex} vpternlogd zmm17{k1}, zmm18, dword ptr [r13-516]{1to16}, 57
evex_25104:
  {evex} vpternlogq xmm17{k1}, xmm18, xmmword ptr [r13+2032], 57
evex_25105:
  {evex} vpternlogq xmm17{k1}, xmm18, xmmword ptr [r13+2048], 57
evex_25106:
  {evex} vpternlogq xmm17{k1}, xmm18, xmmword ptr [r13-2048], 57
evex_25107:
  {evex} vpternlogq xmm17{k1}, xmm18, xmmword ptr [r13-2064], 57
evex_25108:
  {evex} vpternlogq xmm17{k1}, xmm18, qword ptr [r13+1016]{1to2}, 57
evex_25109:
  {evex} vpternlogq xmm17{k1}, xmm18, qword ptr [r13+1024]{1to2}, 57
evex_25110:
  {evex} vpternlogq xmm17{k1}, xmm18, qword ptr [r13-1024]{1to2}, 57
evex_25111:
  {evex} vpternlogq xmm17{k1}, xmm18, qword ptr [r13-1032]{1to2}, 57
evex_25112:
  {evex} vpternlogq ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25113:
  {evex} vpternlogq ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25114:
  {evex} vpternlogq ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25115:
  {evex} vpternlogq ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25116:
  {evex} vpternlogq ymm17{k1}, ymm18, qword ptr [r13+1016]{1to4}, 57
evex_25117:
  {evex} vpternlogq ymm17{k1}, ymm18, qword ptr [r13+1024]{1to4}, 57
evex_25118:
  {evex} vpternlogq ymm17{k1}, ymm18, qword ptr [r13-1024]{1to4}, 57
evex_25119:
  {evex} vpternlogq ymm17{k1}, ymm18, qword ptr [r13-1032]{1to4}, 57
evex_25120:
  {evex} vpternlogq zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25121:
  {evex} vpternlogq zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25122:
  {evex} vpternlogq zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25123:
  {evex} vpternlogq zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25124:
  {evex} vpternlogq zmm17{k1}, zmm18, qword ptr [r13+1016]{1to8}, 57
evex_25125:
  {evex} vpternlogq zmm17{k1}, zmm18, qword ptr [r13+1024]{1to8}, 57
evex_25126:
  {evex} vpternlogq zmm17{k1}, zmm18, qword ptr [r13-1024]{1to8}, 57
evex_25127:
  {evex} vpternlogq zmm17{k1}, zmm18, qword ptr [r13-1032]{1to8}, 57
evex_25128:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25129:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25130:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25131:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25132:
  {evex} vshuff32x4 ymm17{k1}, ymm18, dword ptr [r13+508]{1to8}, 57
evex_25133:
  {evex} vshuff32x4 ymm17{k1}, ymm18, dword ptr [r13+512]{1to8}, 57
evex_25134:
  {evex} vshuff32x4 ymm17{k1}, ymm18, dword ptr [r13-512]{1to8}, 57
evex_25135:
  {evex} vshuff32x4 ymm17{k1}, ymm18, dword ptr [r13-516]{1to8}, 57
evex_25136:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25137:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25138:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25139:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25140:
  {evex} vshuff32x4 zmm17{k1}, zmm18, dword ptr [r13+508]{1to16}, 57
evex_25141:
  {evex} vshuff32x4 zmm17{k1}, zmm18, dword ptr [r13+512]{1to16}, 57
evex_25142:
  {evex} vshuff32x4 zmm17{k1}, zmm18, dword ptr [r13-512]{1to16}, 57
evex_25143:
  {evex} vshuff32x4 zmm17{k1}, zmm18, dword ptr [r13-516]{1to16}, 57
evex_25144:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25145:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25146:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25147:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25148:
  {evex} vshuff64x2 ymm17{k1}, ymm18, qword ptr [r13+1016]{1to4}, 57
evex_25149:
  {evex} vshuff64x2 ymm17{k1}, ymm18, qword ptr [r13+1024]{1to4}, 57
evex_25150:
  {evex} vshuff64x2 ymm17{k1}, ymm18, qword ptr [r13-1024]{1to4}, 57
evex_25151:
  {evex} vshuff64x2 ymm17{k1}, ymm18, qword ptr [r13-1032]{1to4}, 57
evex_25152:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25153:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25154:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25155:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25156:
  {evex} vshuff64x2 zmm17{k1}, zmm18, qword ptr [r13+1016]{1to8}, 57
evex_25157:
  {evex} vshuff64x2 zmm17{k1}, zmm18, qword ptr [r13+1024]{1to8}, 57
evex_25158:
  {evex} vshuff64x2 zmm17{k1}, zmm18, qword ptr [r13-1024]{1to8}, 57
evex_25159:
  {evex} vshuff64x2 zmm17{k1}, zmm18, qword ptr [r13-1032]{1to8}, 57
evex_25160:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25161:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25162:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25163:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25164:
  {evex} vshufi32x4 ymm17{k1}, ymm18, dword ptr [r13+508]{1to8}, 57
evex_25165:
  {evex} vshufi32x4 ymm17{k1}, ymm18, dword ptr [r13+512]{1to8}, 57
evex_25166:
  {evex} vshufi32x4 ymm17{k1}, ymm18, dword ptr [r13-512]{1to8}, 57
evex_25167:
  {evex} vshufi32x4 ymm17{k1}, ymm18, dword ptr [r13-516]{1to8}, 57
evex_25168:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25169:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25170:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25171:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25172:
  {evex} vshufi32x4 zmm17{k1}, zmm18, dword ptr [r13+508]{1to16}, 57
evex_25173:
  {evex} vshufi32x4 zmm17{k1}, zmm18, dword ptr [r13+512]{1to16}, 57
evex_25174:
  {evex} vshufi32x4 zmm17{k1}, zmm18, dword ptr [r13-512]{1to16}, 57
evex_25175:
  {evex} vshufi32x4 zmm17{k1}, zmm18, dword ptr [r13-516]{1to16}, 57
evex_25176:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25177:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25178:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25179:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25180:
  {evex} vshufi64x2 ymm17{k1}, ymm18, qword ptr [r13+1016]{1to4}, 57
evex_25181:
  {evex} vshufi64x2 ymm17{k1}, ymm18, qword ptr [r13+1024]{1to4}, 57
evex_25182:
  {evex} vshufi64x2 ymm17{k1}, ymm18, qword ptr [r13-1024]{1to4}, 57
evex_25183:
  {evex} vshufi64x2 ymm17{k1}, ymm18, qword ptr [r13-1032]{1to4}, 57
evex_25184:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25185:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25186:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25187:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25188:
  {evex} vshufi64x2 zmm17{k1}, zmm18, qword ptr [r13+1016]{1to8}, 57
evex_25189:
  {evex} vshufi64x2 zmm17{k1}, zmm18, qword ptr [r13+1024]{1to8}, 57
evex_25190:
  {evex} vshufi64x2 zmm17{k1}, zmm18, qword ptr [r13-1024]{1to8}, 57
evex_25191:
  {evex} vshufi64x2 zmm17{k1}, zmm18, qword ptr [r13-1032]{1to8}, 57
evex_25192:
  {evex} vshufps xmm17{k1}, xmm18, xmmword ptr [r13+2032], 57
evex_25193:
  {evex} vshufps xmm17{k1}, xmm18, xmmword ptr [r13+2048], 57
evex_25194:
  {evex} vshufps xmm17{k1}, xmm18, xmmword ptr [r13-2048], 57
evex_25195:
  {evex} vshufps xmm17{k1}, xmm18, xmmword ptr [r13-2064], 57
evex_25196:
  {evex} vshufps xmm17{k1}, xmm18, dword ptr [r13+508]{1to4}, 57
evex_25197:
  {evex} vshufps xmm17{k1}, xmm18, dword ptr [r13+512]{1to4}, 57
evex_25198:
  {evex} vshufps xmm17{k1}, xmm18, dword ptr [r13-512]{1to4}, 57
evex_25199:
  {evex} vshufps xmm17{k1}, xmm18, dword ptr [r13-516]{1to4}, 57
evex_25200:
  {evex} vshufps ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25201:
  {evex} vshufps ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25202:
  {evex} vshufps ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25203:
  {evex} vshufps ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25204:
  {evex} vshufps ymm17{k1}, ymm18, dword ptr [r13+508]{1to8}, 57
evex_25205:
  {evex} vshufps ymm17{k1}, ymm18, dword ptr [r13+512]{1to8}, 57
evex_25206:
  {evex} vshufps ymm17{k1}, ymm18, dword ptr [r13-512]{1to8}, 57
evex_25207:
  {evex} vshufps ymm17{k1}, ymm18, dword ptr [r13-516]{1to8}, 57
evex_25208:
  {evex} vshufps zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25209:
  {evex} vshufps zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25210:
  {evex} vshufps zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25211:
  {evex} vshufps zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25212:
  {evex} vshufps zmm17{k1}, zmm18, dword ptr [r13+508]{1to16}, 57
evex_25213:
  {evex} vshufps zmm17{k1}, zmm18, dword ptr [r13+512]{1to16}, 57
evex_25214:
  {evex} vshufps zmm17{k1}, zmm18, dword ptr [r13-512]{1to16}, 57
evex_25215:
  {evex} vshufps zmm17{k1}, zmm18, dword ptr [r13-516]{1to16}, 57
evex_25216:
  {evex} vshufpd xmm17{k1}, xmm18, xmmword ptr [r13+2032], 57
evex_25217:
  {evex} vshufpd xmm17{k1}, xmm18, xmmword ptr [r13+2048], 57
evex_25218:
  {evex} vshufpd xmm17{k1}, xmm18, xmmword ptr [r13-2048], 57
evex_25219:
  {evex} vshufpd xmm17{k1}, xmm18, xmmword ptr [r13-2064], 57
evex_25220:
  {evex} vshufpd xmm17{k1}, xmm18, qword ptr [r13+1016]{1to2}, 57
evex_25221:
  {evex} vshufpd xmm17{k1}, xmm18, qword ptr [r13+1024]{1to2}, 57
evex_25222:
  {evex} vshufpd xmm17{k1}, xmm18, qword ptr [r13-1024]{1to2}, 57
evex_25223:
  {evex} vshufpd xmm17{k1}, xmm18, qword ptr [r13-1032]{1to2}, 57
evex_25224:
  {evex} vshufpd ymm17{k1}, ymm18, ymmword ptr [r13+4064], 57
evex_25225:
  {evex} vshufpd ymm17{k1}, ymm18, ymmword ptr [r13+4096], 57
evex_25226:
  {evex} vshufpd ymm17{k1}, ymm18, ymmword ptr [r13-4096], 57
evex_25227:
  {evex} vshufpd ymm17{k1}, ymm18, ymmword ptr [r13-4128], 57
evex_25228:
  {evex} vshufpd ymm17{k1}, ymm18, qword ptr [r13+1016]{1to4}, 57
evex_25229:
  {evex} vshufpd ymm17{k1}, ymm18, qword ptr [r13+1024]{1to4}, 57
evex_25230:
  {evex} vshufpd ymm17{k1}, ymm18, qword ptr [r13-1024]{1to4}, 57
evex_25231:
  {evex} vshufpd ymm17{k1}, ymm18, qword ptr [r13-1032]{1to4}, 57
evex_25232:
  {evex} vshufpd zmm17{k1}, zmm18, zmmword ptr [r13+8128], 57
evex_25233:
  {evex} vshufpd zmm17{k1}, zmm18, zmmword ptr [r13+8192], 57
evex_25234:
  {evex} vshufpd zmm17{k1}, zmm18, zmmword ptr [r13-8192], 57
evex_25235:
  {evex} vshufpd zmm17{k1}, zmm18, zmmword ptr [r13-8256], 57
evex_25236:
  {evex} vshufpd zmm17{k1}, zmm18, qword ptr [r13+1016]{1to8}, 57
evex_25237:
  {evex} vshufpd zmm17{k1}, zmm18, qword ptr [r13+1024]{1to8}, 57
evex_25238:
  {evex} vshufpd zmm17{k1}, zmm18, qword ptr [r13-1024]{1to8}, 57
evex_25239:
  {evex} vshufpd zmm17{k1}, zmm18, qword ptr [r13-1032]{1to8}, 57
evex_25240:
  {evex} vpermq ymm17{k1}, ymmword ptr [r13+4064], 57
evex_25241:
  {evex} vpermq ymm17{k1}, ymmword ptr [r13+4096], 57
evex_25242:
  {evex} vpermq ymm17{k1}, ymmword ptr [r13-4096], 57
evex_25243:
  {evex} vpermq ymm17{k1}, ymmword ptr [r13-4128], 57
evex_25244:
  {evex} vpermq ymm17{k1}, qword ptr [r13+1016]{1to4}, 57
evex_25245:
  {evex} vpermq ymm17{k1}, qword ptr [r13+1024]{1to4}, 57
evex_25246:
  {evex} vpermq ymm17{k1}, qword ptr [r13-1024]{1to4}, 57
evex_25247:
  {evex} vpermq ymm17{k1}, qword ptr [r13-1032]{1to4}, 57
evex_25248:
  {evex} vpermq zmm17{k1}, zmmword ptr [r13+8128], 57
evex_25249:
  {evex} vpermq zmm17{k1}, zmmword ptr [r13+8192], 57
evex_25250:
  {evex} vpermq zmm17{k1}, zmmword ptr [r13-8192], 57
evex_25251:
  {evex} vpermq zmm17{k1}, zmmword ptr [r13-8256], 57
evex_25252:
  {evex} vpermq zmm17{k1}, qword ptr [r13+1016]{1to8}, 57
evex_25253:
  {evex} vpermq zmm17{k1}, qword ptr [r13+1024]{1to8}, 57
evex_25254:
  {evex} vpermq zmm17{k1}, qword ptr [r13-1024]{1to8}, 57
evex_25255:
  {evex} vpermq zmm17{k1}, qword ptr [r13-1032]{1to8}, 57
evex_25256:
  {evex} vpermpd ymm17{k1}, ymmword ptr [r13+4064], 57
evex_25257:
  {evex} vpermpd ymm17{k1}, ymmword ptr [r13+4096], 57
evex_25258:
  {evex} vpermpd ymm17{k1}, ymmword ptr [r13-4096], 57
evex_25259:
  {evex} vpermpd ymm17{k1}, ymmword ptr [r13-4128], 57
evex_25260:
  {evex} vpermpd ymm17{k1}, qword ptr [r13+1016]{1to4}, 57
evex_25261:
  {evex} vpermpd ymm17{k1}, qword ptr [r13+1024]{1to4}, 57
evex_25262:
  {evex} vpermpd ymm17{k1}, qword ptr [r13-1024]{1to4}, 57
evex_25263:
  {evex} vpermpd ymm17{k1}, qword ptr [r13-1032]{1to4}, 57
evex_25264:
  {evex} vpermpd zmm17{k1}, zmmword ptr [r13+8128], 57
evex_25265:
  {evex} vpermpd zmm17{k1}, zmmword ptr [r13+8192], 57
evex_25266:
  {evex} vpermpd zmm17{k1}, zmmword ptr [r13-8192], 57
evex_25267:
  {evex} vpermpd zmm17{k1}, zmmword ptr [r13-8256], 57
evex_25268:
  {evex} vpermpd zmm17{k1}, qword ptr [r13+1016]{1to8}, 57
evex_25269:
  {evex} vpermpd zmm17{k1}, qword ptr [r13+1024]{1to8}, 57
evex_25270:
  {evex} vpermpd zmm17{k1}, qword ptr [r13-1024]{1to8}, 57
evex_25271:
  {evex} vpermpd zmm17{k1}, qword ptr [r13-1032]{1to8}, 57
evex_25272:
  {evex} vpermilps xmm17{k1}, xmmword ptr [r13+2032], 57
evex_25273:
  {evex} vpermilps xmm17{k1}, xmmword ptr [r13+2048], 57
evex_25274:
  {evex} vpermilps xmm17{k1}, xmmword ptr [r13-2048], 57
evex_25275:
  {evex} vpermilps xmm17{k1}, xmmword ptr [r13-2064], 57
evex_25276:
  {evex} vpermilps xmm17{k1}, dword ptr [r13+508]{1to4}, 57
evex_25277:
  {evex} vpermilps xmm17{k1}, dword ptr [r13+512]{1to4}, 57
evex_25278:
  {evex} vpermilps xmm17{k1}, dword ptr [r13-512]{1to4}, 57
evex_25279:
  {evex} vpermilps xmm17{k1}, dword ptr [r13-516]{1to4}, 57
evex_25280:
  {evex} vpermilps ymm17{k1}, ymmword ptr [r13+4064], 57
evex_25281:
  {evex} vpermilps ymm17{k1}, ymmword ptr [r13+4096], 57
evex_25282:
  {evex} vpermilps ymm17{k1}, ymmword ptr [r13-4096], 57
evex_25283:
  {evex} vpermilps ymm17{k1}, ymmword ptr [r13-4128], 57
evex_25284:
  {evex} vpermilps ymm17{k1}, dword ptr [r13+508]{1to8}, 57
evex_25285:
  {evex} vpermilps ymm17{k1}, dword ptr [r13+512]{1to8}, 57
evex_25286:
  {evex} vpermilps ymm17{k1}, dword ptr [r13-512]{1to8}, 57
evex_25287:
  {evex} vpermilps ymm17{k1}, dword ptr [r13-516]{1to8}, 57
evex_25288:
  {evex} vpermilps zmm17{k1}, zmmword ptr [r13+8128], 57
evex_25289:
  {evex} vpermilps zmm17{k1}, zmmword ptr [r13+8192], 57
evex_25290:
  {evex} vpermilps zmm17{k1}, zmmword ptr [r13-8192], 57
evex_25291:
  {evex} vpermilps zmm17{k1}, zmmword ptr [r13-8256], 57
evex_25292:
  {evex} vpermilps zmm17{k1}, dword ptr [r13+508]{1to16}, 57
evex_25293:
  {evex} vpermilps zmm17{k1}, dword ptr [r13+512]{1to16}, 57
evex_25294:
  {evex} vpermilps zmm17{k1}, dword ptr [r13-512]{1to16}, 57
evex_25295:
  {evex} vpermilps zmm17{k1}, dword ptr [r13-516]{1to16}, 57
evex_25296:
  {evex} vpermilpd xmm17{k1}, xmmword ptr [r13+2032], 57
evex_25297:
  {evex} vpermilpd xmm17{k1}, xmmword ptr [r13+2048], 57
evex_25298:
  {evex} vpermilpd xmm17{k1}, xmmword ptr [r13-2048], 57
evex_25299:
  {evex} vpermilpd xmm17{k1}, xmmword ptr [r13-2064], 57
evex_25300:
  {evex} vpermilpd xmm17{k1}, qword ptr [r13+1016]{1to2}, 57
evex_25301:
  {evex} vpermilpd xmm17{k1}, qword ptr [r13+1024]{1to2}, 57
evex_25302:
  {evex} vpermilpd xmm17{k1}, qword ptr [r13-1024]{1to2}, 57
evex_25303:
  {evex} vpermilpd xmm17{k1}, qword ptr [r13-1032]{1to2}, 57
evex_25304:
  {evex} vpermilpd ymm17{k1}, ymmword ptr [r13+4064], 57
evex_25305:
  {evex} vpermilpd ymm17{k1}, ymmword ptr [r13+4096], 57
evex_25306:
  {evex} vpermilpd ymm17{k1}, ymmword ptr [r13-4096], 57
evex_25307:
  {evex} vpermilpd ymm17{k1}, ymmword ptr [r13-4128], 57
evex_25308:
  {evex} vpermilpd ymm17{k1}, qword ptr [r13+1016]{1to4}, 57
evex_25309:
  {evex} vpermilpd ymm17{k1}, qword ptr [r13+1024]{1to4}, 57
evex_25310:
  {evex} vpermilpd ymm17{k1}, qword ptr [r13-1024]{1to4}, 57
evex_25311:
  {evex} vpermilpd ymm17{k1}, qword ptr [r13-1032]{1to4}, 57
evex_25312:
  {evex} vpermilpd zmm17{k1}, zmmword ptr [r13+8128], 57
evex_25313:
  {evex} vpermilpd zmm17{k1}, zmmword ptr [r13+8192], 57
evex_25314:
  {evex} vpermilpd zmm17{k1}, zmmword ptr [r13-8192], 57
evex_25315:
  {evex} vpermilpd zmm17{k1}, zmmword ptr [r13-8256], 57
evex_25316:
  {evex} vpermilpd zmm17{k1}, qword ptr [r13+1016]{1to8}, 57
evex_25317:
  {evex} vpermilpd zmm17{k1}, qword ptr [r13+1024]{1to8}, 57
evex_25318:
  {evex} vpermilpd zmm17{k1}, qword ptr [r13-1024]{1to8}, 57
evex_25319:
  {evex} vpermilpd zmm17{k1}, qword ptr [r13-1032]{1to8}, 57
evex_25320:
  {evex} valignd xmm17{k1}, xmm18, xmmword ptr [rax], 78
evex_25321:
  {evex} valignd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64], 78
evex_25322:
  {evex} valignd xmm17{k1}, xmm18, xmmword ptr [r12*8+4660], 78
evex_25323:
  {evex} valignd xmm17{k1}, xmm18, xmmword ptr [rip+256], 78
evex_25324:
  {evex} valignd xmm17{k1}, xmm18, dword ptr [rax]{1to4}, 78
evex_25325:
  {evex} valignd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}, 78
evex_25326:
  {evex} valignd xmm17{k1}, xmm18, dword ptr [r12*8+4660]{1to4}, 78
evex_25327:
  {evex} valignd xmm17{k1}, xmm18, dword ptr [rip+256]{1to4}, 78
evex_25328:
  {evex} valignd ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25329:
  {evex} valignd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25330:
  {evex} valignd ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25331:
  {evex} valignd ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25332:
  {evex} valignd ymm17{k1}, ymm18, dword ptr [rax]{1to8}, 78
evex_25333:
  {evex} valignd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}, 78
evex_25334:
  {evex} valignd ymm17{k1}, ymm18, dword ptr [r12*8+4660]{1to8}, 78
evex_25335:
  {evex} valignd ymm17{k1}, ymm18, dword ptr [rip+256]{1to8}, 78
evex_25336:
  {evex} valignd zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25337:
  {evex} valignd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25338:
  {evex} valignd zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25339:
  {evex} valignd zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25340:
  {evex} valignd zmm17{k1}, zmm18, dword ptr [rax]{1to16}, 78
evex_25341:
  {evex} valignd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}, 78
evex_25342:
  {evex} valignd zmm17{k1}, zmm18, dword ptr [r12*8+4660]{1to16}, 78
evex_25343:
  {evex} valignd zmm17{k1}, zmm18, dword ptr [rip+256]{1to16}, 78
evex_25344:
  {evex} valignq xmm17{k1}, xmm18, xmmword ptr [rax], 78
evex_25345:
  {evex} valignq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64], 78
evex_25346:
  {evex} valignq xmm17{k1}, xmm18, xmmword ptr [r12*8+4660], 78
evex_25347:
  {evex} valignq xmm17{k1}, xmm18, xmmword ptr [rip+256], 78
evex_25348:
  {evex} valignq xmm17{k1}, xmm18, qword ptr [rax]{1to2}, 78
evex_25349:
  {evex} valignq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}, 78
evex_25350:
  {evex} valignq xmm17{k1}, xmm18, qword ptr [r12*8+4660]{1to2}, 78
evex_25351:
  {evex} valignq xmm17{k1}, xmm18, qword ptr [rip+256]{1to2}, 78
evex_25352:
  {evex} valignq ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25353:
  {evex} valignq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25354:
  {evex} valignq ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25355:
  {evex} valignq ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25356:
  {evex} valignq ymm17{k1}, ymm18, qword ptr [rax]{1to4}, 78
evex_25357:
  {evex} valignq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}, 78
evex_25358:
  {evex} valignq ymm17{k1}, ymm18, qword ptr [r12*8+4660]{1to4}, 78
evex_25359:
  {evex} valignq ymm17{k1}, ymm18, qword ptr [rip+256]{1to4}, 78
evex_25360:
  {evex} valignq zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25361:
  {evex} valignq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25362:
  {evex} valignq zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25363:
  {evex} valignq zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25364:
  {evex} valignq zmm17{k1}, zmm18, qword ptr [rax]{1to8}, 78
evex_25365:
  {evex} valignq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}, 78
evex_25366:
  {evex} valignq zmm17{k1}, zmm18, qword ptr [r12*8+4660]{1to8}, 78
evex_25367:
  {evex} valignq zmm17{k1}, zmm18, qword ptr [rip+256]{1to8}, 78
evex_25368:
  {evex} vpshufd xmm17{k1}, xmmword ptr [rax], 78
evex_25369:
  {evex} vpshufd xmm17{k1}, xmmword ptr [r13+r12*4+64], 78
evex_25370:
  {evex} vpshufd xmm17{k1}, xmmword ptr [r12*8+4660], 78
evex_25371:
  {evex} vpshufd xmm17{k1}, xmmword ptr [rip+256], 78
evex_25372:
  {evex} vpshufd xmm17{k1}, dword ptr [rax]{1to4}, 78
evex_25373:
  {evex} vpshufd xmm17{k1}, dword ptr [r13+r12*4+64]{1to4}, 78
evex_25374:
  {evex} vpshufd xmm17{k1}, dword ptr [r12*8+4660]{1to4}, 78
evex_25375:
  {evex} vpshufd xmm17{k1}, dword ptr [rip+256]{1to4}, 78
evex_25376:
  {evex} vpshufd ymm17{k1}, ymmword ptr [rax], 78
evex_25377:
  {evex} vpshufd ymm17{k1}, ymmword ptr [r13+r12*4+64], 78
evex_25378:
  {evex} vpshufd ymm17{k1}, ymmword ptr [r12*8+4660], 78
evex_25379:
  {evex} vpshufd ymm17{k1}, ymmword ptr [rip+256], 78
evex_25380:
  {evex} vpshufd ymm17{k1}, dword ptr [rax]{1to8}, 78
evex_25381:
  {evex} vpshufd ymm17{k1}, dword ptr [r13+r12*4+64]{1to8}, 78
evex_25382:
  {evex} vpshufd ymm17{k1}, dword ptr [r12*8+4660]{1to8}, 78
evex_25383:
  {evex} vpshufd ymm17{k1}, dword ptr [rip+256]{1to8}, 78
evex_25384:
  {evex} vpshufd zmm17{k1}, zmmword ptr [rax], 78
evex_25385:
  {evex} vpshufd zmm17{k1}, zmmword ptr [r13+r12*4+64], 78
evex_25386:
  {evex} vpshufd zmm17{k1}, zmmword ptr [r12*8+4660], 78
evex_25387:
  {evex} vpshufd zmm17{k1}, zmmword ptr [rip+256], 78
evex_25388:
  {evex} vpshufd zmm17{k1}, dword ptr [rax]{1to16}, 78
evex_25389:
  {evex} vpshufd zmm17{k1}, dword ptr [r13+r12*4+64]{1to16}, 78
evex_25390:
  {evex} vpshufd zmm17{k1}, dword ptr [r12*8+4660]{1to16}, 78
evex_25391:
  {evex} vpshufd zmm17{k1}, dword ptr [rip+256]{1to16}, 78
evex_25392:
  {evex} vpternlogd xmm17{k1}, xmm18, xmmword ptr [rax], 78
evex_25393:
  {evex} vpternlogd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64], 78
evex_25394:
  {evex} vpternlogd xmm17{k1}, xmm18, xmmword ptr [r12*8+4660], 78
evex_25395:
  {evex} vpternlogd xmm17{k1}, xmm18, xmmword ptr [rip+256], 78
evex_25396:
  {evex} vpternlogd xmm17{k1}, xmm18, dword ptr [rax]{1to4}, 78
evex_25397:
  {evex} vpternlogd xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}, 78
evex_25398:
  {evex} vpternlogd xmm17{k1}, xmm18, dword ptr [r12*8+4660]{1to4}, 78
evex_25399:
  {evex} vpternlogd xmm17{k1}, xmm18, dword ptr [rip+256]{1to4}, 78
evex_25400:
  {evex} vpternlogd ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25401:
  {evex} vpternlogd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25402:
  {evex} vpternlogd ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25403:
  {evex} vpternlogd ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25404:
  {evex} vpternlogd ymm17{k1}, ymm18, dword ptr [rax]{1to8}, 78
evex_25405:
  {evex} vpternlogd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}, 78
evex_25406:
  {evex} vpternlogd ymm17{k1}, ymm18, dword ptr [r12*8+4660]{1to8}, 78
evex_25407:
  {evex} vpternlogd ymm17{k1}, ymm18, dword ptr [rip+256]{1to8}, 78
evex_25408:
  {evex} vpternlogd zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25409:
  {evex} vpternlogd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25410:
  {evex} vpternlogd zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25411:
  {evex} vpternlogd zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25412:
  {evex} vpternlogd zmm17{k1}, zmm18, dword ptr [rax]{1to16}, 78
evex_25413:
  {evex} vpternlogd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}, 78
evex_25414:
  {evex} vpternlogd zmm17{k1}, zmm18, dword ptr [r12*8+4660]{1to16}, 78
evex_25415:
  {evex} vpternlogd zmm17{k1}, zmm18, dword ptr [rip+256]{1to16}, 78
evex_25416:
  {evex} vpternlogq xmm17{k1}, xmm18, xmmword ptr [rax], 78
evex_25417:
  {evex} vpternlogq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64], 78
evex_25418:
  {evex} vpternlogq xmm17{k1}, xmm18, xmmword ptr [r12*8+4660], 78
evex_25419:
  {evex} vpternlogq xmm17{k1}, xmm18, xmmword ptr [rip+256], 78
evex_25420:
  {evex} vpternlogq xmm17{k1}, xmm18, qword ptr [rax]{1to2}, 78
evex_25421:
  {evex} vpternlogq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}, 78
evex_25422:
  {evex} vpternlogq xmm17{k1}, xmm18, qword ptr [r12*8+4660]{1to2}, 78
evex_25423:
  {evex} vpternlogq xmm17{k1}, xmm18, qword ptr [rip+256]{1to2}, 78
evex_25424:
  {evex} vpternlogq ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25425:
  {evex} vpternlogq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25426:
  {evex} vpternlogq ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25427:
  {evex} vpternlogq ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25428:
  {evex} vpternlogq ymm17{k1}, ymm18, qword ptr [rax]{1to4}, 78
evex_25429:
  {evex} vpternlogq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}, 78
evex_25430:
  {evex} vpternlogq ymm17{k1}, ymm18, qword ptr [r12*8+4660]{1to4}, 78
evex_25431:
  {evex} vpternlogq ymm17{k1}, ymm18, qword ptr [rip+256]{1to4}, 78
evex_25432:
  {evex} vpternlogq zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25433:
  {evex} vpternlogq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25434:
  {evex} vpternlogq zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25435:
  {evex} vpternlogq zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25436:
  {evex} vpternlogq zmm17{k1}, zmm18, qword ptr [rax]{1to8}, 78
evex_25437:
  {evex} vpternlogq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}, 78
evex_25438:
  {evex} vpternlogq zmm17{k1}, zmm18, qword ptr [r12*8+4660]{1to8}, 78
evex_25439:
  {evex} vpternlogq zmm17{k1}, zmm18, qword ptr [rip+256]{1to8}, 78
evex_25440:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25441:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25442:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25443:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25444:
  {evex} vshuff32x4 ymm17{k1}, ymm18, dword ptr [rax]{1to8}, 78
evex_25445:
  {evex} vshuff32x4 ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}, 78
evex_25446:
  {evex} vshuff32x4 ymm17{k1}, ymm18, dword ptr [r12*8+4660]{1to8}, 78
evex_25447:
  {evex} vshuff32x4 ymm17{k1}, ymm18, dword ptr [rip+256]{1to8}, 78
evex_25448:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25449:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25450:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25451:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25452:
  {evex} vshuff32x4 zmm17{k1}, zmm18, dword ptr [rax]{1to16}, 78
evex_25453:
  {evex} vshuff32x4 zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}, 78
evex_25454:
  {evex} vshuff32x4 zmm17{k1}, zmm18, dword ptr [r12*8+4660]{1to16}, 78
evex_25455:
  {evex} vshuff32x4 zmm17{k1}, zmm18, dword ptr [rip+256]{1to16}, 78
evex_25456:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25457:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25458:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25459:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25460:
  {evex} vshuff64x2 ymm17{k1}, ymm18, qword ptr [rax]{1to4}, 78
evex_25461:
  {evex} vshuff64x2 ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}, 78
evex_25462:
  {evex} vshuff64x2 ymm17{k1}, ymm18, qword ptr [r12*8+4660]{1to4}, 78
evex_25463:
  {evex} vshuff64x2 ymm17{k1}, ymm18, qword ptr [rip+256]{1to4}, 78
evex_25464:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25465:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25466:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25467:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25468:
  {evex} vshuff64x2 zmm17{k1}, zmm18, qword ptr [rax]{1to8}, 78
evex_25469:
  {evex} vshuff64x2 zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}, 78
evex_25470:
  {evex} vshuff64x2 zmm17{k1}, zmm18, qword ptr [r12*8+4660]{1to8}, 78
evex_25471:
  {evex} vshuff64x2 zmm17{k1}, zmm18, qword ptr [rip+256]{1to8}, 78
evex_25472:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25473:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25474:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25475:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25476:
  {evex} vshufi32x4 ymm17{k1}, ymm18, dword ptr [rax]{1to8}, 78
evex_25477:
  {evex} vshufi32x4 ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}, 78
evex_25478:
  {evex} vshufi32x4 ymm17{k1}, ymm18, dword ptr [r12*8+4660]{1to8}, 78
evex_25479:
  {evex} vshufi32x4 ymm17{k1}, ymm18, dword ptr [rip+256]{1to8}, 78
evex_25480:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25481:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25482:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25483:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25484:
  {evex} vshufi32x4 zmm17{k1}, zmm18, dword ptr [rax]{1to16}, 78
evex_25485:
  {evex} vshufi32x4 zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}, 78
evex_25486:
  {evex} vshufi32x4 zmm17{k1}, zmm18, dword ptr [r12*8+4660]{1to16}, 78
evex_25487:
  {evex} vshufi32x4 zmm17{k1}, zmm18, dword ptr [rip+256]{1to16}, 78
evex_25488:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25489:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25490:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25491:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25492:
  {evex} vshufi64x2 ymm17{k1}, ymm18, qword ptr [rax]{1to4}, 78
evex_25493:
  {evex} vshufi64x2 ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}, 78
evex_25494:
  {evex} vshufi64x2 ymm17{k1}, ymm18, qword ptr [r12*8+4660]{1to4}, 78
evex_25495:
  {evex} vshufi64x2 ymm17{k1}, ymm18, qword ptr [rip+256]{1to4}, 78
evex_25496:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25497:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25498:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25499:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25500:
  {evex} vshufi64x2 zmm17{k1}, zmm18, qword ptr [rax]{1to8}, 78
evex_25501:
  {evex} vshufi64x2 zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}, 78
evex_25502:
  {evex} vshufi64x2 zmm17{k1}, zmm18, qword ptr [r12*8+4660]{1to8}, 78
evex_25503:
  {evex} vshufi64x2 zmm17{k1}, zmm18, qword ptr [rip+256]{1to8}, 78
evex_25504:
  {evex} vshufps xmm17{k1}, xmm18, xmmword ptr [rax], 78
evex_25505:
  {evex} vshufps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64], 78
evex_25506:
  {evex} vshufps xmm17{k1}, xmm18, xmmword ptr [r12*8+4660], 78
evex_25507:
  {evex} vshufps xmm17{k1}, xmm18, xmmword ptr [rip+256], 78
evex_25508:
  {evex} vshufps xmm17{k1}, xmm18, dword ptr [rax]{1to4}, 78
evex_25509:
  {evex} vshufps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}, 78
evex_25510:
  {evex} vshufps xmm17{k1}, xmm18, dword ptr [r12*8+4660]{1to4}, 78
evex_25511:
  {evex} vshufps xmm17{k1}, xmm18, dword ptr [rip+256]{1to4}, 78
evex_25512:
  {evex} vshufps ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25513:
  {evex} vshufps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25514:
  {evex} vshufps ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25515:
  {evex} vshufps ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25516:
  {evex} vshufps ymm17{k1}, ymm18, dword ptr [rax]{1to8}, 78
evex_25517:
  {evex} vshufps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}, 78
evex_25518:
  {evex} vshufps ymm17{k1}, ymm18, dword ptr [r12*8+4660]{1to8}, 78
evex_25519:
  {evex} vshufps ymm17{k1}, ymm18, dword ptr [rip+256]{1to8}, 78
evex_25520:
  {evex} vshufps zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25521:
  {evex} vshufps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25522:
  {evex} vshufps zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25523:
  {evex} vshufps zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25524:
  {evex} vshufps zmm17{k1}, zmm18, dword ptr [rax]{1to16}, 78
evex_25525:
  {evex} vshufps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}, 78
evex_25526:
  {evex} vshufps zmm17{k1}, zmm18, dword ptr [r12*8+4660]{1to16}, 78
evex_25527:
  {evex} vshufps zmm17{k1}, zmm18, dword ptr [rip+256]{1to16}, 78
evex_25528:
  {evex} vshufpd xmm17{k1}, xmm18, xmmword ptr [rax], 78
evex_25529:
  {evex} vshufpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64], 78
evex_25530:
  {evex} vshufpd xmm17{k1}, xmm18, xmmword ptr [r12*8+4660], 78
evex_25531:
  {evex} vshufpd xmm17{k1}, xmm18, xmmword ptr [rip+256], 78
evex_25532:
  {evex} vshufpd xmm17{k1}, xmm18, qword ptr [rax]{1to2}, 78
evex_25533:
  {evex} vshufpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}, 78
evex_25534:
  {evex} vshufpd xmm17{k1}, xmm18, qword ptr [r12*8+4660]{1to2}, 78
evex_25535:
  {evex} vshufpd xmm17{k1}, xmm18, qword ptr [rip+256]{1to2}, 78
evex_25536:
  {evex} vshufpd ymm17{k1}, ymm18, ymmword ptr [rax], 78
evex_25537:
  {evex} vshufpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 78
evex_25538:
  {evex} vshufpd ymm17{k1}, ymm18, ymmword ptr [r12*8+4660], 78
evex_25539:
  {evex} vshufpd ymm17{k1}, ymm18, ymmword ptr [rip+256], 78
evex_25540:
  {evex} vshufpd ymm17{k1}, ymm18, qword ptr [rax]{1to4}, 78
evex_25541:
  {evex} vshufpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}, 78
evex_25542:
  {evex} vshufpd ymm17{k1}, ymm18, qword ptr [r12*8+4660]{1to4}, 78
evex_25543:
  {evex} vshufpd ymm17{k1}, ymm18, qword ptr [rip+256]{1to4}, 78
evex_25544:
  {evex} vshufpd zmm17{k1}, zmm18, zmmword ptr [rax], 78
evex_25545:
  {evex} vshufpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 78
evex_25546:
  {evex} vshufpd zmm17{k1}, zmm18, zmmword ptr [r12*8+4660], 78
evex_25547:
  {evex} vshufpd zmm17{k1}, zmm18, zmmword ptr [rip+256], 78
evex_25548:
  {evex} vshufpd zmm17{k1}, zmm18, qword ptr [rax]{1to8}, 78
evex_25549:
  {evex} vshufpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}, 78
evex_25550:
  {evex} vshufpd zmm17{k1}, zmm18, qword ptr [r12*8+4660]{1to8}, 78
evex_25551:
  {evex} vshufpd zmm17{k1}, zmm18, qword ptr [rip+256]{1to8}, 78
evex_25552:
  {evex} vpermq ymm17{k1}, ymmword ptr [rax], 78
evex_25553:
  {evex} vpermq ymm17{k1}, ymmword ptr [r13+r12*4+64], 78
evex_25554:
  {evex} vpermq ymm17{k1}, ymmword ptr [r12*8+4660], 78
evex_25555:
  {evex} vpermq ymm17{k1}, ymmword ptr [rip+256], 78
evex_25556:
  {evex} vpermq ymm17{k1}, qword ptr [rax]{1to4}, 78
evex_25557:
  {evex} vpermq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}, 78
evex_25558:
  {evex} vpermq ymm17{k1}, qword ptr [r12*8+4660]{1to4}, 78
evex_25559:
  {evex} vpermq ymm17{k1}, qword ptr [rip+256]{1to4}, 78
evex_25560:
  {evex} vpermq zmm17{k1}, zmmword ptr [rax], 78
evex_25561:
  {evex} vpermq zmm17{k1}, zmmword ptr [r13+r12*4+64], 78
evex_25562:
  {evex} vpermq zmm17{k1}, zmmword ptr [r12*8+4660], 78
evex_25563:
  {evex} vpermq zmm17{k1}, zmmword ptr [rip+256], 78
evex_25564:
  {evex} vpermq zmm17{k1}, qword ptr [rax]{1to8}, 78
evex_25565:
  {evex} vpermq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}, 78
evex_25566:
  {evex} vpermq zmm17{k1}, qword ptr [r12*8+4660]{1to8}, 78
evex_25567:
  {evex} vpermq zmm17{k1}, qword ptr [rip+256]{1to8}, 78
evex_25568:
  {evex} vpermpd ymm17{k1}, ymmword ptr [rax], 78
evex_25569:
  {evex} vpermpd ymm17{k1}, ymmword ptr [r13+r12*4+64], 78
evex_25570:
  {evex} vpermpd ymm17{k1}, ymmword ptr [r12*8+4660], 78
evex_25571:
  {evex} vpermpd ymm17{k1}, ymmword ptr [rip+256], 78
evex_25572:
  {evex} vpermpd ymm17{k1}, qword ptr [rax]{1to4}, 78
evex_25573:
  {evex} vpermpd ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}, 78
evex_25574:
  {evex} vpermpd ymm17{k1}, qword ptr [r12*8+4660]{1to4}, 78
evex_25575:
  {evex} vpermpd ymm17{k1}, qword ptr [rip+256]{1to4}, 78
evex_25576:
  {evex} vpermpd zmm17{k1}, zmmword ptr [rax], 78
evex_25577:
  {evex} vpermpd zmm17{k1}, zmmword ptr [r13+r12*4+64], 78
evex_25578:
  {evex} vpermpd zmm17{k1}, zmmword ptr [r12*8+4660], 78
evex_25579:
  {evex} vpermpd zmm17{k1}, zmmword ptr [rip+256], 78
evex_25580:
  {evex} vpermpd zmm17{k1}, qword ptr [rax]{1to8}, 78
evex_25581:
  {evex} vpermpd zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}, 78
evex_25582:
  {evex} vpermpd zmm17{k1}, qword ptr [r12*8+4660]{1to8}, 78
evex_25583:
  {evex} vpermpd zmm17{k1}, qword ptr [rip+256]{1to8}, 78
evex_25584:
  {evex} vpermilps xmm17{k1}, xmmword ptr [rax], 78
evex_25585:
  {evex} vpermilps xmm17{k1}, xmmword ptr [r13+r12*4+64], 78
evex_25586:
  {evex} vpermilps xmm17{k1}, xmmword ptr [r12*8+4660], 78
evex_25587:
  {evex} vpermilps xmm17{k1}, xmmword ptr [rip+256], 78
evex_25588:
  {evex} vpermilps xmm17{k1}, dword ptr [rax]{1to4}, 78
evex_25589:
  {evex} vpermilps xmm17{k1}, dword ptr [r13+r12*4+64]{1to4}, 78
evex_25590:
  {evex} vpermilps xmm17{k1}, dword ptr [r12*8+4660]{1to4}, 78
evex_25591:
  {evex} vpermilps xmm17{k1}, dword ptr [rip+256]{1to4}, 78
evex_25592:
  {evex} vpermilps ymm17{k1}, ymmword ptr [rax], 78
evex_25593:
  {evex} vpermilps ymm17{k1}, ymmword ptr [r13+r12*4+64], 78
evex_25594:
  {evex} vpermilps ymm17{k1}, ymmword ptr [r12*8+4660], 78
evex_25595:
  {evex} vpermilps ymm17{k1}, ymmword ptr [rip+256], 78
evex_25596:
  {evex} vpermilps ymm17{k1}, dword ptr [rax]{1to8}, 78
evex_25597:
  {evex} vpermilps ymm17{k1}, dword ptr [r13+r12*4+64]{1to8}, 78
evex_25598:
  {evex} vpermilps ymm17{k1}, dword ptr [r12*8+4660]{1to8}, 78
evex_25599:
  {evex} vpermilps ymm17{k1}, dword ptr [rip+256]{1to8}, 78
evex_25600:
  {evex} vpermilps zmm17{k1}, zmmword ptr [rax], 78
evex_25601:
  {evex} vpermilps zmm17{k1}, zmmword ptr [r13+r12*4+64], 78
evex_25602:
  {evex} vpermilps zmm17{k1}, zmmword ptr [r12*8+4660], 78
evex_25603:
  {evex} vpermilps zmm17{k1}, zmmword ptr [rip+256], 78
evex_25604:
  {evex} vpermilps zmm17{k1}, dword ptr [rax]{1to16}, 78
evex_25605:
  {evex} vpermilps zmm17{k1}, dword ptr [r13+r12*4+64]{1to16}, 78
evex_25606:
  {evex} vpermilps zmm17{k1}, dword ptr [r12*8+4660]{1to16}, 78
evex_25607:
  {evex} vpermilps zmm17{k1}, dword ptr [rip+256]{1to16}, 78
evex_25608:
  {evex} vpermilpd xmm17{k1}, xmmword ptr [rax], 78
evex_25609:
  {evex} vpermilpd xmm17{k1}, xmmword ptr [r13+r12*4+64], 78
evex_25610:
  {evex} vpermilpd xmm17{k1}, xmmword ptr [r12*8+4660], 78
evex_25611:
  {evex} vpermilpd xmm17{k1}, xmmword ptr [rip+256], 78
evex_25612:
  {evex} vpermilpd xmm17{k1}, qword ptr [rax]{1to2}, 78
evex_25613:
  {evex} vpermilpd xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}, 78
evex_25614:
  {evex} vpermilpd xmm17{k1}, qword ptr [r12*8+4660]{1to2}, 78
evex_25615:
  {evex} vpermilpd xmm17{k1}, qword ptr [rip+256]{1to2}, 78
evex_25616:
  {evex} vpermilpd ymm17{k1}, ymmword ptr [rax], 78
evex_25617:
  {evex} vpermilpd ymm17{k1}, ymmword ptr [r13+r12*4+64], 78
evex_25618:
  {evex} vpermilpd ymm17{k1}, ymmword ptr [r12*8+4660], 78
evex_25619:
  {evex} vpermilpd ymm17{k1}, ymmword ptr [rip+256], 78
evex_25620:
  {evex} vpermilpd ymm17{k1}, qword ptr [rax]{1to4}, 78
evex_25621:
  {evex} vpermilpd ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}, 78
evex_25622:
  {evex} vpermilpd ymm17{k1}, qword ptr [r12*8+4660]{1to4}, 78
evex_25623:
  {evex} vpermilpd ymm17{k1}, qword ptr [rip+256]{1to4}, 78
evex_25624:
  {evex} vpermilpd zmm17{k1}, zmmword ptr [rax], 78
evex_25625:
  {evex} vpermilpd zmm17{k1}, zmmword ptr [r13+r12*4+64], 78
evex_25626:
  {evex} vpermilpd zmm17{k1}, zmmword ptr [r12*8+4660], 78
evex_25627:
  {evex} vpermilpd zmm17{k1}, zmmword ptr [rip+256], 78
evex_25628:
  {evex} vpermilpd zmm17{k1}, qword ptr [rax]{1to8}, 78
evex_25629:
  {evex} vpermilpd zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}, 78
evex_25630:
  {evex} vpermilpd zmm17{k1}, qword ptr [r12*8+4660]{1to8}, 78
evex_25631:
  {evex} vpermilpd zmm17{k1}, qword ptr [rip+256]{1to8}, 78
evex_25632:
  {evex} valignd xmm17{k1}, xmm18, xmm31, 0
evex_25633:
  {evex} valignd xmm17{k1}, xmm18, xmm31, 1
evex_25634:
  {evex} valignd xmm17{k1}, xmm18, xmm31, 127
evex_25635:
  {evex} valignd xmm17{k1}, xmm18, xmm31, 128
evex_25636:
  {evex} valignd xmm17{k1}, xmm18, xmm31, 255
evex_25637:
  {evex} valignd ymm17{k1}, ymm18, ymm31, 0
evex_25638:
  {evex} valignd ymm17{k1}, ymm18, ymm31, 1
evex_25639:
  {evex} valignd ymm17{k1}, ymm18, ymm31, 127
evex_25640:
  {evex} valignd ymm17{k1}, ymm18, ymm31, 128
evex_25641:
  {evex} valignd ymm17{k1}, ymm18, ymm31, 255
evex_25642:
  {evex} valignd zmm17{k1}, zmm18, zmm31, 0
evex_25643:
  {evex} valignd zmm17{k1}, zmm18, zmm31, 1
evex_25644:
  {evex} valignd zmm17{k1}, zmm18, zmm31, 127
evex_25645:
  {evex} valignd zmm17{k1}, zmm18, zmm31, 128
evex_25646:
  {evex} valignd zmm17{k1}, zmm18, zmm31, 255
evex_25647:
  {evex} valignq xmm17{k1}, xmm18, xmm31, 0
evex_25648:
  {evex} valignq xmm17{k1}, xmm18, xmm31, 1
evex_25649:
  {evex} valignq xmm17{k1}, xmm18, xmm31, 127
evex_25650:
  {evex} valignq xmm17{k1}, xmm18, xmm31, 128
evex_25651:
  {evex} valignq xmm17{k1}, xmm18, xmm31, 255
evex_25652:
  {evex} valignq ymm17{k1}, ymm18, ymm31, 0
evex_25653:
  {evex} valignq ymm17{k1}, ymm18, ymm31, 1
evex_25654:
  {evex} valignq ymm17{k1}, ymm18, ymm31, 127
evex_25655:
  {evex} valignq ymm17{k1}, ymm18, ymm31, 128
evex_25656:
  {evex} valignq ymm17{k1}, ymm18, ymm31, 255
evex_25657:
  {evex} valignq zmm17{k1}, zmm18, zmm31, 0
evex_25658:
  {evex} valignq zmm17{k1}, zmm18, zmm31, 1
evex_25659:
  {evex} valignq zmm17{k1}, zmm18, zmm31, 127
evex_25660:
  {evex} valignq zmm17{k1}, zmm18, zmm31, 128
evex_25661:
  {evex} valignq zmm17{k1}, zmm18, zmm31, 255
evex_25662:
  {evex} vpshufd xmm17{k1}, xmm31, 0
evex_25663:
  {evex} vpshufd xmm17{k1}, xmm31, 1
evex_25664:
  {evex} vpshufd xmm17{k1}, xmm31, 127
evex_25665:
  {evex} vpshufd xmm17{k1}, xmm31, 128
evex_25666:
  {evex} vpshufd xmm17{k1}, xmm31, 255
evex_25667:
  {evex} vpshufd ymm17{k1}, ymm31, 0
evex_25668:
  {evex} vpshufd ymm17{k1}, ymm31, 1
evex_25669:
  {evex} vpshufd ymm17{k1}, ymm31, 127
evex_25670:
  {evex} vpshufd ymm17{k1}, ymm31, 128
evex_25671:
  {evex} vpshufd ymm17{k1}, ymm31, 255
evex_25672:
  {evex} vpshufd zmm17{k1}, zmm31, 0
evex_25673:
  {evex} vpshufd zmm17{k1}, zmm31, 1
evex_25674:
  {evex} vpshufd zmm17{k1}, zmm31, 127
evex_25675:
  {evex} vpshufd zmm17{k1}, zmm31, 128
evex_25676:
  {evex} vpshufd zmm17{k1}, zmm31, 255
evex_25677:
  {evex} vpternlogd xmm17{k1}, xmm18, xmm31, 0
evex_25678:
  {evex} vpternlogd xmm17{k1}, xmm18, xmm31, 1
evex_25679:
  {evex} vpternlogd xmm17{k1}, xmm18, xmm31, 127
evex_25680:
  {evex} vpternlogd xmm17{k1}, xmm18, xmm31, 128
evex_25681:
  {evex} vpternlogd xmm17{k1}, xmm18, xmm31, 255
evex_25682:
  {evex} vpternlogd ymm17{k1}, ymm18, ymm31, 0
evex_25683:
  {evex} vpternlogd ymm17{k1}, ymm18, ymm31, 1
evex_25684:
  {evex} vpternlogd ymm17{k1}, ymm18, ymm31, 127
evex_25685:
  {evex} vpternlogd ymm17{k1}, ymm18, ymm31, 128
evex_25686:
  {evex} vpternlogd ymm17{k1}, ymm18, ymm31, 255
evex_25687:
  {evex} vpternlogd zmm17{k1}, zmm18, zmm31, 0
evex_25688:
  {evex} vpternlogd zmm17{k1}, zmm18, zmm31, 1
evex_25689:
  {evex} vpternlogd zmm17{k1}, zmm18, zmm31, 127
evex_25690:
  {evex} vpternlogd zmm17{k1}, zmm18, zmm31, 128
evex_25691:
  {evex} vpternlogd zmm17{k1}, zmm18, zmm31, 255
evex_25692:
  {evex} vpternlogq xmm17{k1}, xmm18, xmm31, 0
evex_25693:
  {evex} vpternlogq xmm17{k1}, xmm18, xmm31, 1
evex_25694:
  {evex} vpternlogq xmm17{k1}, xmm18, xmm31, 127
evex_25695:
  {evex} vpternlogq xmm17{k1}, xmm18, xmm31, 128
evex_25696:
  {evex} vpternlogq xmm17{k1}, xmm18, xmm31, 255
evex_25697:
  {evex} vpternlogq ymm17{k1}, ymm18, ymm31, 0
evex_25698:
  {evex} vpternlogq ymm17{k1}, ymm18, ymm31, 1
evex_25699:
  {evex} vpternlogq ymm17{k1}, ymm18, ymm31, 127
evex_25700:
  {evex} vpternlogq ymm17{k1}, ymm18, ymm31, 128
evex_25701:
  {evex} vpternlogq ymm17{k1}, ymm18, ymm31, 255
evex_25702:
  {evex} vpternlogq zmm17{k1}, zmm18, zmm31, 0
evex_25703:
  {evex} vpternlogq zmm17{k1}, zmm18, zmm31, 1
evex_25704:
  {evex} vpternlogq zmm17{k1}, zmm18, zmm31, 127
evex_25705:
  {evex} vpternlogq zmm17{k1}, zmm18, zmm31, 128
evex_25706:
  {evex} vpternlogq zmm17{k1}, zmm18, zmm31, 255
evex_25707:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymm31, 0
evex_25708:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymm31, 1
evex_25709:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymm31, 127
evex_25710:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymm31, 128
evex_25711:
  {evex} vshuff32x4 ymm17{k1}, ymm18, ymm31, 255
evex_25712:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmm31, 0
evex_25713:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmm31, 1
evex_25714:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmm31, 127
evex_25715:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmm31, 128
evex_25716:
  {evex} vshuff32x4 zmm17{k1}, zmm18, zmm31, 255
evex_25717:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymm31, 0
evex_25718:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymm31, 1
evex_25719:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymm31, 127
evex_25720:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymm31, 128
evex_25721:
  {evex} vshuff64x2 ymm17{k1}, ymm18, ymm31, 255
evex_25722:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmm31, 0
evex_25723:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmm31, 1
evex_25724:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmm31, 127
evex_25725:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmm31, 128
evex_25726:
  {evex} vshuff64x2 zmm17{k1}, zmm18, zmm31, 255
evex_25727:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymm31, 0
evex_25728:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymm31, 1
evex_25729:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymm31, 127
evex_25730:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymm31, 128
evex_25731:
  {evex} vshufi32x4 ymm17{k1}, ymm18, ymm31, 255
evex_25732:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmm31, 0
evex_25733:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmm31, 1
evex_25734:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmm31, 127
evex_25735:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmm31, 128
evex_25736:
  {evex} vshufi32x4 zmm17{k1}, zmm18, zmm31, 255
evex_25737:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymm31, 0
evex_25738:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymm31, 1
evex_25739:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymm31, 127
evex_25740:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymm31, 128
evex_25741:
  {evex} vshufi64x2 ymm17{k1}, ymm18, ymm31, 255
evex_25742:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmm31, 0
evex_25743:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmm31, 1
evex_25744:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmm31, 127
evex_25745:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmm31, 128
evex_25746:
  {evex} vshufi64x2 zmm17{k1}, zmm18, zmm31, 255
evex_25747:
  {evex} vshufps xmm17{k1}, xmm18, xmm31, 0
evex_25748:
  {evex} vshufps xmm17{k1}, xmm18, xmm31, 1
evex_25749:
  {evex} vshufps xmm17{k1}, xmm18, xmm31, 127
evex_25750:
  {evex} vshufps xmm17{k1}, xmm18, xmm31, 128
evex_25751:
  {evex} vshufps xmm17{k1}, xmm18, xmm31, 255
evex_25752:
  {evex} vshufps ymm17{k1}, ymm18, ymm31, 0
evex_25753:
  {evex} vshufps ymm17{k1}, ymm18, ymm31, 1
evex_25754:
  {evex} vshufps ymm17{k1}, ymm18, ymm31, 127
evex_25755:
  {evex} vshufps ymm17{k1}, ymm18, ymm31, 128
evex_25756:
  {evex} vshufps ymm17{k1}, ymm18, ymm31, 255
evex_25757:
  {evex} vshufps zmm17{k1}, zmm18, zmm31, 0
evex_25758:
  {evex} vshufps zmm17{k1}, zmm18, zmm31, 1
evex_25759:
  {evex} vshufps zmm17{k1}, zmm18, zmm31, 127
evex_25760:
  {evex} vshufps zmm17{k1}, zmm18, zmm31, 128
evex_25761:
  {evex} vshufps zmm17{k1}, zmm18, zmm31, 255
evex_25762:
  {evex} vshufpd xmm17{k1}, xmm18, xmm31, 0
evex_25763:
  {evex} vshufpd xmm17{k1}, xmm18, xmm31, 1
evex_25764:
  {evex} vshufpd xmm17{k1}, xmm18, xmm31, 127
evex_25765:
  {evex} vshufpd xmm17{k1}, xmm18, xmm31, 128
evex_25766:
  {evex} vshufpd xmm17{k1}, xmm18, xmm31, 255
evex_25767:
  {evex} vshufpd ymm17{k1}, ymm18, ymm31, 0
evex_25768:
  {evex} vshufpd ymm17{k1}, ymm18, ymm31, 1
evex_25769:
  {evex} vshufpd ymm17{k1}, ymm18, ymm31, 127
evex_25770:
  {evex} vshufpd ymm17{k1}, ymm18, ymm31, 128
evex_25771:
  {evex} vshufpd ymm17{k1}, ymm18, ymm31, 255
evex_25772:
  {evex} vshufpd zmm17{k1}, zmm18, zmm31, 0
evex_25773:
  {evex} vshufpd zmm17{k1}, zmm18, zmm31, 1
evex_25774:
  {evex} vshufpd zmm17{k1}, zmm18, zmm31, 127
evex_25775:
  {evex} vshufpd zmm17{k1}, zmm18, zmm31, 128
evex_25776:
  {evex} vshufpd zmm17{k1}, zmm18, zmm31, 255
evex_25777:
  {evex} vpermq ymm17{k1}, ymm31, 0
evex_25778:
  {evex} vpermq ymm17{k1}, ymm31, 1
evex_25779:
  {evex} vpermq ymm17{k1}, ymm31, 127
evex_25780:
  {evex} vpermq ymm17{k1}, ymm31, 128
evex_25781:
  {evex} vpermq ymm17{k1}, ymm31, 255
evex_25782:
  {evex} vpermq zmm17{k1}, zmm31, 0
evex_25783:
  {evex} vpermq zmm17{k1}, zmm31, 1
evex_25784:
  {evex} vpermq zmm17{k1}, zmm31, 127
evex_25785:
  {evex} vpermq zmm17{k1}, zmm31, 128
evex_25786:
  {evex} vpermq zmm17{k1}, zmm31, 255
evex_25787:
  {evex} vpermpd ymm17{k1}, ymm31, 0
evex_25788:
  {evex} vpermpd ymm17{k1}, ymm31, 1
evex_25789:
  {evex} vpermpd ymm17{k1}, ymm31, 127
evex_25790:
  {evex} vpermpd ymm17{k1}, ymm31, 128
evex_25791:
  {evex} vpermpd ymm17{k1}, ymm31, 255
evex_25792:
  {evex} vpermpd zmm17{k1}, zmm31, 0
evex_25793:
  {evex} vpermpd zmm17{k1}, zmm31, 1
evex_25794:
  {evex} vpermpd zmm17{k1}, zmm31, 127
evex_25795:
  {evex} vpermpd zmm17{k1}, zmm31, 128
evex_25796:
  {evex} vpermpd zmm17{k1}, zmm31, 255
evex_25797:
  {evex} vpermilps xmm17{k1}, xmm31, 0
evex_25798:
  {evex} vpermilps xmm17{k1}, xmm31, 1
evex_25799:
  {evex} vpermilps xmm17{k1}, xmm31, 127
evex_25800:
  {evex} vpermilps xmm17{k1}, xmm31, 128
evex_25801:
  {evex} vpermilps xmm17{k1}, xmm31, 255
evex_25802:
  {evex} vpermilps ymm17{k1}, ymm31, 0
evex_25803:
  {evex} vpermilps ymm17{k1}, ymm31, 1
evex_25804:
  {evex} vpermilps ymm17{k1}, ymm31, 127
evex_25805:
  {evex} vpermilps ymm17{k1}, ymm31, 128
evex_25806:
  {evex} vpermilps ymm17{k1}, ymm31, 255
evex_25807:
  {evex} vpermilps zmm17{k1}, zmm31, 0
evex_25808:
  {evex} vpermilps zmm17{k1}, zmm31, 1
evex_25809:
  {evex} vpermilps zmm17{k1}, zmm31, 127
evex_25810:
  {evex} vpermilps zmm17{k1}, zmm31, 128
evex_25811:
  {evex} vpermilps zmm17{k1}, zmm31, 255
evex_25812:
  {evex} vpermilpd xmm17{k1}, xmm31, 0
evex_25813:
  {evex} vpermilpd xmm17{k1}, xmm31, 1
evex_25814:
  {evex} vpermilpd xmm17{k1}, xmm31, 127
evex_25815:
  {evex} vpermilpd xmm17{k1}, xmm31, 128
evex_25816:
  {evex} vpermilpd xmm17{k1}, xmm31, 255
evex_25817:
  {evex} vpermilpd ymm17{k1}, ymm31, 0
evex_25818:
  {evex} vpermilpd ymm17{k1}, ymm31, 1
evex_25819:
  {evex} vpermilpd ymm17{k1}, ymm31, 127
evex_25820:
  {evex} vpermilpd ymm17{k1}, ymm31, 128
evex_25821:
  {evex} vpermilpd ymm17{k1}, ymm31, 255
evex_25822:
  {evex} vpermilpd zmm17{k1}, zmm31, 0
evex_25823:
  {evex} vpermilpd zmm17{k1}, zmm31, 1
evex_25824:
  {evex} vpermilpd zmm17{k1}, zmm31, 127
evex_25825:
  {evex} vpermilpd zmm17{k1}, zmm31, 128
evex_25826:
  {evex} vpermilpd zmm17{k1}, zmm31, 255
evex_25827:
  {evex} valignd xmm17{k1}, xmm17, xmm17, 27
evex_25828:
  {evex} valignd ymm17{k1}, ymm17, ymm17, 27
evex_25829:
  {evex} valignd zmm17{k1}, zmm17, zmm17, 27
evex_25830:
  {evex} valignq xmm17{k1}, xmm17, xmm17, 27
evex_25831:
  {evex} valignq ymm17{k1}, ymm17, ymm17, 27
evex_25832:
  {evex} valignq zmm17{k1}, zmm17, zmm17, 27
evex_25833:
  {evex} vpshufd xmm17{k1}, xmm17, 27
evex_25834:
  {evex} vpshufd ymm17{k1}, ymm17, 27
evex_25835:
  {evex} vpshufd zmm17{k1}, zmm17, 27
evex_25836:
  {evex} vpternlogd xmm17{k1}, xmm17, xmm17, 27
evex_25837:
  {evex} vpternlogd ymm17{k1}, ymm17, ymm17, 27
evex_25838:
  {evex} vpternlogd zmm17{k1}, zmm17, zmm17, 27
evex_25839:
  {evex} vpternlogq xmm17{k1}, xmm17, xmm17, 27
evex_25840:
  {evex} vpternlogq ymm17{k1}, ymm17, ymm17, 27
evex_25841:
  {evex} vpternlogq zmm17{k1}, zmm17, zmm17, 27
evex_25842:
  {evex} vshuff32x4 ymm17{k1}, ymm17, ymm17, 27
evex_25843:
  {evex} vshuff32x4 zmm17{k1}, zmm17, zmm17, 27
evex_25844:
  {evex} vshuff64x2 ymm17{k1}, ymm17, ymm17, 27
evex_25845:
  {evex} vshuff64x2 zmm17{k1}, zmm17, zmm17, 27
evex_25846:
  {evex} vshufi32x4 ymm17{k1}, ymm17, ymm17, 27
evex_25847:
  {evex} vshufi32x4 zmm17{k1}, zmm17, zmm17, 27
evex_25848:
  {evex} vshufi64x2 ymm17{k1}, ymm17, ymm17, 27
evex_25849:
  {evex} vshufi64x2 zmm17{k1}, zmm17, zmm17, 27
evex_25850:
  {evex} vshufps xmm17{k1}, xmm17, xmm17, 27
evex_25851:
  {evex} vshufps ymm17{k1}, ymm17, ymm17, 27
evex_25852:
  {evex} vshufps zmm17{k1}, zmm17, zmm17, 27
evex_25853:
  {evex} vshufpd xmm17{k1}, xmm17, xmm17, 27
evex_25854:
  {evex} vshufpd ymm17{k1}, ymm17, ymm17, 27
evex_25855:
  {evex} vshufpd zmm17{k1}, zmm17, zmm17, 27
evex_25856:
  {evex} vpermq ymm17{k1}, ymm17, 27
evex_25857:
  {evex} vpermq zmm17{k1}, zmm17, 27
evex_25858:
  {evex} vpermpd ymm17{k1}, ymm17, 27
evex_25859:
  {evex} vpermpd zmm17{k1}, zmm17, 27
evex_25860:
  {evex} vpermilps xmm17{k1}, xmm17, 27
evex_25861:
  {evex} vpermilps ymm17{k1}, ymm17, 27
evex_25862:
  {evex} vpermilps zmm17{k1}, zmm17, 27
evex_25863:
  {evex} vpermilpd xmm17{k1}, xmm17, 27
evex_25864:
  {evex} vpermilpd ymm17{k1}, ymm17, 27
evex_25865:
  {evex} vpermilpd zmm17{k1}, zmm17, 27
