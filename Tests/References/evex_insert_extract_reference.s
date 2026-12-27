.intel_syntax noprefix
.text
evex_28454:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmm31, 1
evex_28455:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 1
evex_28456:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmm31, 1
evex_28457:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 1
evex_28458:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymm31, 1
evex_28459:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 1
evex_28460:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmm31, 1
evex_28461:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 1
evex_28462:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmm31, 1
evex_28463:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 1
evex_28464:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymm31, 1
evex_28465:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 1
evex_28466:
  {evex} vextractf32x4 xmm5{k1}, ymm17, 1
evex_28467:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 1
evex_28468:
  {evex} vextractf32x4 xmm5{k1}, zmm17, 1
evex_28469:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_28470:
  {evex} vextractf64x4 ymm5{k1}, zmm17, 1
evex_28471:
  {evex} vextractf64x4 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_28472:
  {evex} vextracti32x4 xmm5{k1}, ymm17, 1
evex_28473:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 1
evex_28474:
  {evex} vextracti32x4 xmm5{k1}, zmm17, 1
evex_28475:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_28476:
  {evex} vextracti64x4 ymm5{k1}, zmm17, 1
evex_28477:
  {evex} vextracti64x4 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_28478:
  {evex} vinsertf32x4 ymm0{k1}, ymm1, xmm2, 1
evex_28479:
  {evex} vinsertf32x4 ymm7{k1}, ymm15, xmm14, 1
evex_28480:
  {evex} vinsertf32x4 ymm16{k1}, ymm31, xmm30, 1
evex_28481:
  {evex} vinsertf32x4 ymm31{k1}, ymm16, xmm17, 1
evex_28482:
  {evex} vinsertf32x4 zmm0{k1}, zmm1, xmm2, 1
evex_28483:
  {evex} vinsertf32x4 zmm7{k1}, zmm15, xmm14, 1
evex_28484:
  {evex} vinsertf32x4 zmm16{k1}, zmm31, xmm30, 1
evex_28485:
  {evex} vinsertf32x4 zmm31{k1}, zmm16, xmm17, 1
evex_28486:
  {evex} vinsertf64x4 zmm0{k1}, zmm1, ymm2, 1
evex_28487:
  {evex} vinsertf64x4 zmm7{k1}, zmm15, ymm14, 1
evex_28488:
  {evex} vinsertf64x4 zmm16{k1}, zmm31, ymm30, 1
evex_28489:
  {evex} vinsertf64x4 zmm31{k1}, zmm16, ymm17, 1
evex_28490:
  {evex} vinserti32x4 ymm0{k1}, ymm1, xmm2, 1
evex_28491:
  {evex} vinserti32x4 ymm7{k1}, ymm15, xmm14, 1
evex_28492:
  {evex} vinserti32x4 ymm16{k1}, ymm31, xmm30, 1
evex_28493:
  {evex} vinserti32x4 ymm31{k1}, ymm16, xmm17, 1
evex_28494:
  {evex} vinserti32x4 zmm0{k1}, zmm1, xmm2, 1
evex_28495:
  {evex} vinserti32x4 zmm7{k1}, zmm15, xmm14, 1
evex_28496:
  {evex} vinserti32x4 zmm16{k1}, zmm31, xmm30, 1
evex_28497:
  {evex} vinserti32x4 zmm31{k1}, zmm16, xmm17, 1
evex_28498:
  {evex} vinserti64x4 zmm0{k1}, zmm1, ymm2, 1
evex_28499:
  {evex} vinserti64x4 zmm7{k1}, zmm15, ymm14, 1
evex_28500:
  {evex} vinserti64x4 zmm16{k1}, zmm31, ymm30, 1
evex_28501:
  {evex} vinserti64x4 zmm31{k1}, zmm16, ymm17, 1
evex_28502:
  {evex} vextractf32x4 xmm0{k1}, ymm1, 1
evex_28503:
  {evex} vextractf32x4 xmm7{k1}, ymm15, 1
evex_28504:
  {evex} vextractf32x4 xmm16{k1}, ymm31, 1
evex_28505:
  {evex} vextractf32x4 xmm31{k1}, ymm16, 1
evex_28506:
  {evex} vextractf32x4 xmm0{k1}, zmm1, 1
evex_28507:
  {evex} vextractf32x4 xmm7{k1}, zmm15, 1
evex_28508:
  {evex} vextractf32x4 xmm16{k1}, zmm31, 1
evex_28509:
  {evex} vextractf32x4 xmm31{k1}, zmm16, 1
evex_28510:
  {evex} vextractf64x4 ymm0{k1}, zmm1, 1
evex_28511:
  {evex} vextractf64x4 ymm7{k1}, zmm15, 1
evex_28512:
  {evex} vextractf64x4 ymm16{k1}, zmm31, 1
evex_28513:
  {evex} vextractf64x4 ymm31{k1}, zmm16, 1
evex_28514:
  {evex} vextracti32x4 xmm0{k1}, ymm1, 1
evex_28515:
  {evex} vextracti32x4 xmm7{k1}, ymm15, 1
evex_28516:
  {evex} vextracti32x4 xmm16{k1}, ymm31, 1
evex_28517:
  {evex} vextracti32x4 xmm31{k1}, ymm16, 1
evex_28518:
  {evex} vextracti32x4 xmm0{k1}, zmm1, 1
evex_28519:
  {evex} vextracti32x4 xmm7{k1}, zmm15, 1
evex_28520:
  {evex} vextracti32x4 xmm16{k1}, zmm31, 1
evex_28521:
  {evex} vextracti32x4 xmm31{k1}, zmm16, 1
evex_28522:
  {evex} vextracti64x4 ymm0{k1}, zmm1, 1
evex_28523:
  {evex} vextracti64x4 ymm7{k1}, zmm15, 1
evex_28524:
  {evex} vextracti64x4 ymm16{k1}, zmm31, 1
evex_28525:
  {evex} vextracti64x4 ymm31{k1}, zmm16, 1
evex_28526:
  {evex} vinsertf32x4 ymm5, ymm17, xmm31, 2
evex_28527:
  {evex} vinsertf32x4 ymm5, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28528:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmm31, 2
evex_28529:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28530:
  {evex} vinsertf32x4 ymm5{k7}, ymm17, xmm31, 2
evex_28531:
  {evex} vinsertf32x4 ymm5{k7}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28532:
  {evex} vinsertf32x4 ymm5{k1}{z}, ymm17, xmm31, 2
evex_28533:
  {evex} vinsertf32x4 ymm5{k1}{z}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28534:
  {evex} vinsertf32x4 ymm5{k7}{z}, ymm17, xmm31, 2
evex_28535:
  {evex} vinsertf32x4 ymm5{k7}{z}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28536:
  {evex} vinsertf32x4 zmm5, zmm17, xmm31, 2
evex_28537:
  {evex} vinsertf32x4 zmm5, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28538:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmm31, 2
evex_28539:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28540:
  {evex} vinsertf32x4 zmm5{k7}, zmm17, xmm31, 2
evex_28541:
  {evex} vinsertf32x4 zmm5{k7}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28542:
  {evex} vinsertf32x4 zmm5{k1}{z}, zmm17, xmm31, 2
evex_28543:
  {evex} vinsertf32x4 zmm5{k1}{z}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28544:
  {evex} vinsertf32x4 zmm5{k7}{z}, zmm17, xmm31, 2
evex_28545:
  {evex} vinsertf32x4 zmm5{k7}{z}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28546:
  {evex} vinsertf64x4 zmm5, zmm17, ymm31, 2
evex_28547:
  {evex} vinsertf64x4 zmm5, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28548:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymm31, 2
evex_28549:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28550:
  {evex} vinsertf64x4 zmm5{k7}, zmm17, ymm31, 2
evex_28551:
  {evex} vinsertf64x4 zmm5{k7}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28552:
  {evex} vinsertf64x4 zmm5{k1}{z}, zmm17, ymm31, 2
evex_28553:
  {evex} vinsertf64x4 zmm5{k1}{z}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28554:
  {evex} vinsertf64x4 zmm5{k7}{z}, zmm17, ymm31, 2
evex_28555:
  {evex} vinsertf64x4 zmm5{k7}{z}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28556:
  {evex} vinserti32x4 ymm5, ymm17, xmm31, 2
evex_28557:
  {evex} vinserti32x4 ymm5, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28558:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmm31, 2
evex_28559:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28560:
  {evex} vinserti32x4 ymm5{k7}, ymm17, xmm31, 2
evex_28561:
  {evex} vinserti32x4 ymm5{k7}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28562:
  {evex} vinserti32x4 ymm5{k1}{z}, ymm17, xmm31, 2
evex_28563:
  {evex} vinserti32x4 ymm5{k1}{z}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28564:
  {evex} vinserti32x4 ymm5{k7}{z}, ymm17, xmm31, 2
evex_28565:
  {evex} vinserti32x4 ymm5{k7}{z}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_28566:
  {evex} vinserti32x4 zmm5, zmm17, xmm31, 2
evex_28567:
  {evex} vinserti32x4 zmm5, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28568:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmm31, 2
evex_28569:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28570:
  {evex} vinserti32x4 zmm5{k7}, zmm17, xmm31, 2
evex_28571:
  {evex} vinserti32x4 zmm5{k7}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28572:
  {evex} vinserti32x4 zmm5{k1}{z}, zmm17, xmm31, 2
evex_28573:
  {evex} vinserti32x4 zmm5{k1}{z}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28574:
  {evex} vinserti32x4 zmm5{k7}{z}, zmm17, xmm31, 2
evex_28575:
  {evex} vinserti32x4 zmm5{k7}{z}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_28576:
  {evex} vinserti64x4 zmm5, zmm17, ymm31, 2
evex_28577:
  {evex} vinserti64x4 zmm5, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28578:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymm31, 2
evex_28579:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28580:
  {evex} vinserti64x4 zmm5{k7}, zmm17, ymm31, 2
evex_28581:
  {evex} vinserti64x4 zmm5{k7}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28582:
  {evex} vinserti64x4 zmm5{k1}{z}, zmm17, ymm31, 2
evex_28583:
  {evex} vinserti64x4 zmm5{k1}{z}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28584:
  {evex} vinserti64x4 zmm5{k7}{z}, zmm17, ymm31, 2
evex_28585:
  {evex} vinserti64x4 zmm5{k7}{z}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_28586:
  {evex} vextractf32x4 xmm5, ymm17, 2
evex_28587:
  {evex} vextractf32x4 xmm5{k1}, ymm17, 2
evex_28588:
  {evex} vextractf32x4 xmm5{k7}, ymm17, 2
evex_28589:
  {evex} vextractf32x4 xmm5{k1}{z}, ymm17, 2
evex_28590:
  {evex} vextractf32x4 xmm5{k7}{z}, ymm17, 2
evex_28591:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64], ymm17, 2
evex_28592:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 2
evex_28593:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64]{k7}, ymm17, 2
evex_28594:
  {evex} vextractf32x4 xmm5, zmm17, 2
evex_28595:
  {evex} vextractf32x4 xmm5{k1}, zmm17, 2
evex_28596:
  {evex} vextractf32x4 xmm5{k7}, zmm17, 2
evex_28597:
  {evex} vextractf32x4 xmm5{k1}{z}, zmm17, 2
evex_28598:
  {evex} vextractf32x4 xmm5{k7}{z}, zmm17, 2
evex_28599:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64], zmm17, 2
evex_28600:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 2
evex_28601:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64]{k7}, zmm17, 2
evex_28602:
  {evex} vextractf64x4 ymm5, zmm17, 2
evex_28603:
  {evex} vextractf64x4 ymm5{k1}, zmm17, 2
evex_28604:
  {evex} vextractf64x4 ymm5{k7}, zmm17, 2
evex_28605:
  {evex} vextractf64x4 ymm5{k1}{z}, zmm17, 2
evex_28606:
  {evex} vextractf64x4 ymm5{k7}{z}, zmm17, 2
evex_28607:
  {evex} vextractf64x4 ymmword ptr [r13+r12*4+64], zmm17, 2
evex_28608:
  {evex} vextractf64x4 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 2
evex_28609:
  {evex} vextractf64x4 ymmword ptr [r13+r12*4+64]{k7}, zmm17, 2
evex_28610:
  {evex} vextracti32x4 xmm5, ymm17, 2
evex_28611:
  {evex} vextracti32x4 xmm5{k1}, ymm17, 2
evex_28612:
  {evex} vextracti32x4 xmm5{k7}, ymm17, 2
evex_28613:
  {evex} vextracti32x4 xmm5{k1}{z}, ymm17, 2
evex_28614:
  {evex} vextracti32x4 xmm5{k7}{z}, ymm17, 2
evex_28615:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64], ymm17, 2
evex_28616:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 2
evex_28617:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64]{k7}, ymm17, 2
evex_28618:
  {evex} vextracti32x4 xmm5, zmm17, 2
evex_28619:
  {evex} vextracti32x4 xmm5{k1}, zmm17, 2
evex_28620:
  {evex} vextracti32x4 xmm5{k7}, zmm17, 2
evex_28621:
  {evex} vextracti32x4 xmm5{k1}{z}, zmm17, 2
evex_28622:
  {evex} vextracti32x4 xmm5{k7}{z}, zmm17, 2
evex_28623:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64], zmm17, 2
evex_28624:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 2
evex_28625:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64]{k7}, zmm17, 2
evex_28626:
  {evex} vextracti64x4 ymm5, zmm17, 2
evex_28627:
  {evex} vextracti64x4 ymm5{k1}, zmm17, 2
evex_28628:
  {evex} vextracti64x4 ymm5{k7}, zmm17, 2
evex_28629:
  {evex} vextracti64x4 ymm5{k1}{z}, zmm17, 2
evex_28630:
  {evex} vextracti64x4 ymm5{k7}{z}, zmm17, 2
evex_28631:
  {evex} vextracti64x4 ymmword ptr [r13+r12*4+64], zmm17, 2
evex_28632:
  {evex} vextracti64x4 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 2
evex_28633:
  {evex} vextracti64x4 ymmword ptr [r13+r12*4+64]{k7}, zmm17, 2
evex_28634:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmm31, 0
evex_28635:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmm31, 1
evex_28636:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmm31, 2
evex_28637:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmm31, 3
evex_28638:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmm31, 127
evex_28639:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmm31, 128
evex_28640:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmm31, 255
evex_28641:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmm31, 0
evex_28642:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmm31, 1
evex_28643:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmm31, 2
evex_28644:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmm31, 3
evex_28645:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmm31, 127
evex_28646:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmm31, 128
evex_28647:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmm31, 255
evex_28648:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymm31, 0
evex_28649:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymm31, 1
evex_28650:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymm31, 2
evex_28651:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymm31, 3
evex_28652:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymm31, 127
evex_28653:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymm31, 128
evex_28654:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymm31, 255
evex_28655:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmm31, 0
evex_28656:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmm31, 1
evex_28657:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmm31, 2
evex_28658:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmm31, 3
evex_28659:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmm31, 127
evex_28660:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmm31, 128
evex_28661:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmm31, 255
evex_28662:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmm31, 0
evex_28663:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmm31, 1
evex_28664:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmm31, 2
evex_28665:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmm31, 3
evex_28666:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmm31, 127
evex_28667:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmm31, 128
evex_28668:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmm31, 255
evex_28669:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymm31, 0
evex_28670:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymm31, 1
evex_28671:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymm31, 2
evex_28672:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymm31, 3
evex_28673:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymm31, 127
evex_28674:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymm31, 128
evex_28675:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymm31, 255
evex_28676:
  {evex} vextractf32x4 xmm5{k1}, ymm17, 0
evex_28677:
  {evex} vextractf32x4 xmm5{k1}, ymm17, 1
evex_28678:
  {evex} vextractf32x4 xmm5{k1}, ymm17, 2
evex_28679:
  {evex} vextractf32x4 xmm5{k1}, ymm17, 3
evex_28680:
  {evex} vextractf32x4 xmm5{k1}, ymm17, 127
evex_28681:
  {evex} vextractf32x4 xmm5{k1}, ymm17, 128
evex_28682:
  {evex} vextractf32x4 xmm5{k1}, ymm17, 255
evex_28683:
  {evex} vextractf32x4 xmm5{k1}, zmm17, 0
evex_28684:
  {evex} vextractf32x4 xmm5{k1}, zmm17, 1
evex_28685:
  {evex} vextractf32x4 xmm5{k1}, zmm17, 2
evex_28686:
  {evex} vextractf32x4 xmm5{k1}, zmm17, 3
evex_28687:
  {evex} vextractf32x4 xmm5{k1}, zmm17, 127
evex_28688:
  {evex} vextractf32x4 xmm5{k1}, zmm17, 128
evex_28689:
  {evex} vextractf32x4 xmm5{k1}, zmm17, 255
evex_28690:
  {evex} vextractf64x4 ymm5{k1}, zmm17, 0
evex_28691:
  {evex} vextractf64x4 ymm5{k1}, zmm17, 1
evex_28692:
  {evex} vextractf64x4 ymm5{k1}, zmm17, 2
evex_28693:
  {evex} vextractf64x4 ymm5{k1}, zmm17, 3
evex_28694:
  {evex} vextractf64x4 ymm5{k1}, zmm17, 127
evex_28695:
  {evex} vextractf64x4 ymm5{k1}, zmm17, 128
evex_28696:
  {evex} vextractf64x4 ymm5{k1}, zmm17, 255
evex_28697:
  {evex} vextracti32x4 xmm5{k1}, ymm17, 0
evex_28698:
  {evex} vextracti32x4 xmm5{k1}, ymm17, 1
evex_28699:
  {evex} vextracti32x4 xmm5{k1}, ymm17, 2
evex_28700:
  {evex} vextracti32x4 xmm5{k1}, ymm17, 3
evex_28701:
  {evex} vextracti32x4 xmm5{k1}, ymm17, 127
evex_28702:
  {evex} vextracti32x4 xmm5{k1}, ymm17, 128
evex_28703:
  {evex} vextracti32x4 xmm5{k1}, ymm17, 255
evex_28704:
  {evex} vextracti32x4 xmm5{k1}, zmm17, 0
evex_28705:
  {evex} vextracti32x4 xmm5{k1}, zmm17, 1
evex_28706:
  {evex} vextracti32x4 xmm5{k1}, zmm17, 2
evex_28707:
  {evex} vextracti32x4 xmm5{k1}, zmm17, 3
evex_28708:
  {evex} vextracti32x4 xmm5{k1}, zmm17, 127
evex_28709:
  {evex} vextracti32x4 xmm5{k1}, zmm17, 128
evex_28710:
  {evex} vextracti32x4 xmm5{k1}, zmm17, 255
evex_28711:
  {evex} vextracti64x4 ymm5{k1}, zmm17, 0
evex_28712:
  {evex} vextracti64x4 ymm5{k1}, zmm17, 1
evex_28713:
  {evex} vextracti64x4 ymm5{k1}, zmm17, 2
evex_28714:
  {evex} vextracti64x4 ymm5{k1}, zmm17, 3
evex_28715:
  {evex} vextracti64x4 ymm5{k1}, zmm17, 127
evex_28716:
  {evex} vextracti64x4 ymm5{k1}, zmm17, 128
evex_28717:
  {evex} vextracti64x4 ymm5{k1}, zmm17, 255
evex_28718:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [r13+2032], 1
evex_28719:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [r13+2048], 1
evex_28720:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [r13-2048], 1
evex_28721:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [r13-2064], 1
evex_28722:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [r13+2032], 1
evex_28723:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [r13+2048], 1
evex_28724:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [r13-2048], 1
evex_28725:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [r13-2064], 1
evex_28726:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [r13+4064], 1
evex_28727:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [r13+4096], 1
evex_28728:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [r13-4096], 1
evex_28729:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [r13-4128], 1
evex_28730:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [r13+2032], 1
evex_28731:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [r13+2048], 1
evex_28732:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [r13-2048], 1
evex_28733:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [r13-2064], 1
evex_28734:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [r13+2032], 1
evex_28735:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [r13+2048], 1
evex_28736:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [r13-2048], 1
evex_28737:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [r13-2064], 1
evex_28738:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [r13+4064], 1
evex_28739:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [r13+4096], 1
evex_28740:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [r13-4096], 1
evex_28741:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [r13-4128], 1
evex_28742:
  {evex} vextractf32x4 xmmword ptr [r13+2032]{k1}, ymm17, 1
evex_28743:
  {evex} vextractf32x4 xmmword ptr [r13+2048]{k1}, ymm17, 1
evex_28744:
  {evex} vextractf32x4 xmmword ptr [r13-2048]{k1}, ymm17, 1
evex_28745:
  {evex} vextractf32x4 xmmword ptr [r13-2064]{k1}, ymm17, 1
evex_28746:
  {evex} vextractf32x4 xmmword ptr [r13+2032]{k1}, zmm17, 1
evex_28747:
  {evex} vextractf32x4 xmmword ptr [r13+2048]{k1}, zmm17, 1
evex_28748:
  {evex} vextractf32x4 xmmword ptr [r13-2048]{k1}, zmm17, 1
evex_28749:
  {evex} vextractf32x4 xmmword ptr [r13-2064]{k1}, zmm17, 1
evex_28750:
  {evex} vextractf64x4 ymmword ptr [r13+4064]{k1}, zmm17, 1
evex_28751:
  {evex} vextractf64x4 ymmword ptr [r13+4096]{k1}, zmm17, 1
evex_28752:
  {evex} vextractf64x4 ymmword ptr [r13-4096]{k1}, zmm17, 1
evex_28753:
  {evex} vextractf64x4 ymmword ptr [r13-4128]{k1}, zmm17, 1
evex_28754:
  {evex} vextracti32x4 xmmword ptr [r13+2032]{k1}, ymm17, 1
evex_28755:
  {evex} vextracti32x4 xmmword ptr [r13+2048]{k1}, ymm17, 1
evex_28756:
  {evex} vextracti32x4 xmmword ptr [r13-2048]{k1}, ymm17, 1
evex_28757:
  {evex} vextracti32x4 xmmword ptr [r13-2064]{k1}, ymm17, 1
evex_28758:
  {evex} vextracti32x4 xmmword ptr [r13+2032]{k1}, zmm17, 1
evex_28759:
  {evex} vextracti32x4 xmmword ptr [r13+2048]{k1}, zmm17, 1
evex_28760:
  {evex} vextracti32x4 xmmword ptr [r13-2048]{k1}, zmm17, 1
evex_28761:
  {evex} vextracti32x4 xmmword ptr [r13-2064]{k1}, zmm17, 1
evex_28762:
  {evex} vextracti64x4 ymmword ptr [r13+4064]{k1}, zmm17, 1
evex_28763:
  {evex} vextracti64x4 ymmword ptr [r13+4096]{k1}, zmm17, 1
evex_28764:
  {evex} vextracti64x4 ymmword ptr [r13-4096]{k1}, zmm17, 1
evex_28765:
  {evex} vextracti64x4 ymmword ptr [r13-4128]{k1}, zmm17, 1
evex_28766:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [rax], 1
evex_28767:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 1
evex_28768:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [r12*8+4660], 1
evex_28769:
  {evex} vinsertf32x4 ymm5{k1}, ymm17, xmmword ptr [rip+256], 1
evex_28770:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [rax], 1
evex_28771:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 1
evex_28772:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [r12*8+4660], 1
evex_28773:
  {evex} vinsertf32x4 zmm5{k1}, zmm17, xmmword ptr [rip+256], 1
evex_28774:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [rax], 1
evex_28775:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 1
evex_28776:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [r12*8+4660], 1
evex_28777:
  {evex} vinsertf64x4 zmm5{k1}, zmm17, ymmword ptr [rip+256], 1
evex_28778:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [rax], 1
evex_28779:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 1
evex_28780:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [r12*8+4660], 1
evex_28781:
  {evex} vinserti32x4 ymm5{k1}, ymm17, xmmword ptr [rip+256], 1
evex_28782:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [rax], 1
evex_28783:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 1
evex_28784:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [r12*8+4660], 1
evex_28785:
  {evex} vinserti32x4 zmm5{k1}, zmm17, xmmword ptr [rip+256], 1
evex_28786:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [rax], 1
evex_28787:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 1
evex_28788:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [r12*8+4660], 1
evex_28789:
  {evex} vinserti64x4 zmm5{k1}, zmm17, ymmword ptr [rip+256], 1
evex_28790:
  {evex} vextractf32x4 xmmword ptr [rax]{k1}, ymm17, 1
evex_28791:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 1
evex_28792:
  {evex} vextractf32x4 xmmword ptr [r12*8+4660]{k1}, ymm17, 1
evex_28793:
  {evex} vextractf32x4 xmmword ptr [rip+256]{k1}, ymm17, 1
evex_28794:
  {evex} vextractf32x4 xmmword ptr [rax]{k1}, zmm17, 1
evex_28795:
  {evex} vextractf32x4 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_28796:
  {evex} vextractf32x4 xmmword ptr [r12*8+4660]{k1}, zmm17, 1
evex_28797:
  {evex} vextractf32x4 xmmword ptr [rip+256]{k1}, zmm17, 1
evex_28798:
  {evex} vextractf64x4 ymmword ptr [rax]{k1}, zmm17, 1
evex_28799:
  {evex} vextractf64x4 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_28800:
  {evex} vextractf64x4 ymmword ptr [r12*8+4660]{k1}, zmm17, 1
evex_28801:
  {evex} vextractf64x4 ymmword ptr [rip+256]{k1}, zmm17, 1
evex_28802:
  {evex} vextracti32x4 xmmword ptr [rax]{k1}, ymm17, 1
evex_28803:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 1
evex_28804:
  {evex} vextracti32x4 xmmword ptr [r12*8+4660]{k1}, ymm17, 1
evex_28805:
  {evex} vextracti32x4 xmmword ptr [rip+256]{k1}, ymm17, 1
evex_28806:
  {evex} vextracti32x4 xmmword ptr [rax]{k1}, zmm17, 1
evex_28807:
  {evex} vextracti32x4 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_28808:
  {evex} vextracti32x4 xmmword ptr [r12*8+4660]{k1}, zmm17, 1
evex_28809:
  {evex} vextracti32x4 xmmword ptr [rip+256]{k1}, zmm17, 1
evex_28810:
  {evex} vextracti64x4 ymmword ptr [rax]{k1}, zmm17, 1
evex_28811:
  {evex} vextracti64x4 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_28812:
  {evex} vextracti64x4 ymmword ptr [r12*8+4660]{k1}, zmm17, 1
evex_28813:
  {evex} vextracti64x4 ymmword ptr [rip+256]{k1}, zmm17, 1
evex_28814:
  {evex} vinsertf32x4 ymm17{k1}, ymm17, xmm17, 1
evex_28815:
  {evex} vinsertf32x4 zmm17{k1}, zmm17, xmm17, 1
evex_28816:
  {evex} vinsertf64x4 zmm17{k1}, zmm17, ymm17, 1
evex_28817:
  {evex} vinserti32x4 ymm17{k1}, ymm17, xmm17, 1
evex_28818:
  {evex} vinserti32x4 zmm17{k1}, zmm17, xmm17, 1
evex_28819:
  {evex} vinserti64x4 zmm17{k1}, zmm17, ymm17, 1
evex_28820:
  {evex} vextractf32x4 xmm17{k1}, ymm17, 1
evex_28821:
  {evex} vextractf32x4 xmm17{k1}, zmm17, 1
evex_28822:
  {evex} vextractf64x4 ymm17{k1}, zmm17, 1
evex_28823:
  {evex} vextracti32x4 xmm17{k1}, ymm17, 1
evex_28824:
  {evex} vextracti32x4 xmm17{k1}, zmm17, 1
evex_28825:
  {evex} vextracti64x4 ymm17{k1}, zmm17, 1
