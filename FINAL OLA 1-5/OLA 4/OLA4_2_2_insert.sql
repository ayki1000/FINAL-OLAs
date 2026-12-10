USE ola4_bilbasen;
SET NAMES utf8mb4;
START TRANSACTION;
INSERT INTO models (make, model) VALUES ('VW', 'T-Roc');
INSERT INTO models (make, model) VALUES ('VW', 'Passat');
INSERT INTO models (make, model) VALUES ('VW', 'T-Cross');
INSERT INTO models (make, model) VALUES ('VW', 'Golf VIII');
INSERT INTO models (make, model) VALUES ('VW', 'Touran');
INSERT INTO models (make, model) VALUES ('VW', 'Up!');
INSERT INTO models (make, model) VALUES ('VW', 'Polo');
INSERT INTO models (make, model) VALUES ('VW', 'Tiguan');
INSERT INTO models (make, model) VALUES ('VW', 'Golf VII');
INSERT INTO models (make, model) VALUES ('VW', 'Golf Sportsvan');
INSERT INTO models (make, model) VALUES ('VW', 'Golf I');
INSERT INTO models (make, model) VALUES ('VW', 'Golf VI');
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7052073', 'VW', 'T-Roc', '1,5 TSi 150 Sport DSG 5d', 1.5, '9/2019', 2019, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/15-tsi-150-sport-dsg-5d/7052073', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6996342', 'VW', 'Passat', '2,0 TSi 210 R-line Variant DSG 5d', 2, '10/2013', 2013, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/passat/20-tsi-210-r-line-variant-dsg-5d/6996342', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6862734', 'VW', 'T-Roc', '1,5 TSi 150 R-line DSG 5d', 1.5, '6/2022', 2022, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/15-tsi-150-r-line-dsg-5d/6862734', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7015760', 'VW', 'T-Cross', '1,0 TSi 115 Life DSG 5d', 1, '6/2019', 2019, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-cross/10-tsi-115-life-dsg-5d/7015760', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6966555', 'VW', 'Golf VIII', '1,5 eTSi 150 R-line Variant DSG 5d', 1.5, '7/2021', 2021, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-viii/15-etsi-150-r-line-variant-dsg-5d/6966555', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7037951', 'VW', 'Touran', '1,8 TSi 180 Highline DSG 7prs 5d', 1.8, '6/2017', 2017, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/touran/18-tsi-180-highline-dsg-7prs-5d/7037951', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7015734', 'VW', 'Up!', '1,0 60 Move Up! BMT 5d', 1, '3/2014', 2014, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-60-move-up-bmt-5d/7015734', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6894585', 'VW', 'Up!', '1,0 60 Move Up! BMT 5d', 1, '11/2015', 2015, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-60-move-up-bmt-5d/6894585', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6830578', 'VW', 'Passat', '1,5 TSi 150 Highline Variant DSG 5d', 1.5, '9/2019', 2019, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/passat/15-tsi-150-highline-variant-dsg-5d/6830578', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7015698', 'VW', 'Polo', '1,5 TSi 150 R-line DSG 5d', 1.5, '11/2019', 2019, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/15-tsi-150-r-line-dsg-5d/7015698', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7037857', 'VW', 'Polo', '1,0 TSi 110 Highline DSG 5d', 1, '3/2021', 2021, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/10-tsi-110-highline-dsg-5d/7037857', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7061246', 'VW', 'Polo', '1,2 TSi 90 Comfortline DSG BMT 5d', 1.2, '10/2014', 2014, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/12-tsi-90-comfortline-dsg-bmt-5d/7061246', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7005383', 'VW', 'Tiguan', '1,4 TSi 150 R-line DSG 4Motion 5d', 1.4, '10/2018', 2018, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/tiguan/14-tsi-150-r-line-dsg-4motion-5d/7005383', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7033767', 'VW', 'Up!', '1,0 MPi 60 Move Up! ASG BMT 5d', 1, '12/2016', 2016, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-mpi-60-move-up-asg-bmt-5d/7033767', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7037808', 'VW', 'Touran', '1,5 TSi 150 Highline DSG 5d', 1.5, '3/2021', 2021, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/touran/15-tsi-150-highline-dsg-5d/7037808', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6915614', 'VW', 'Passat', '1,5 TSi 150 Comfortline Variant DSG 5d', 1.5, '11/2018', 2018, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/passat/15-tsi-150-comfortline-variant-dsg-5d/6915614', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7001242', 'VW', 'Up!', '1,0 75 High Up! BMT 5d', 1, '7/2013', 2013, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-75-high-up-bmt-5d/7001242', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7023800', 'VW', 'Up!', '1,0 MPi 65 Move Up! 5d', 1, '12/2020', 2020, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-mpi-65-move-up-5d/7023800', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7033696', 'VW', 'T-Cross', '1,0 TSi 110 Style DSG 5d', 1, '12/2021', 2021, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-cross/10-tsi-110-style-dsg-5d/7033696', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7061231', 'VW', 'Golf VII', '1,5 TSi 150 Comfortline DSG 5d', 1.5, '1/2019', 2019, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-vii/15-tsi-150-comfortline-dsg-5d/7061231', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6906596', 'VW', 'Polo', '1,2 TSi 90 Comfortline BMT 5d', 1.2, '1/2016', 2016, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/12-tsi-90-comfortline-bmt-5d/6906596', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7005311', 'VW', 'Polo', '1,0 TSi 110 Highline DSG 5d', 1, '3/2021', 2021, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/10-tsi-110-highline-dsg-5d/7005311', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6996294', 'VW', 'Touran', '1,4 TSi 150 Highline DSG 5d', 1.4, '2/2018', 2018, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/touran/14-tsi-150-highline-dsg-5d/6996294', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6828925', 'VW', 'Golf VII', '1,4 TSi 122 Comfortline BMT 5d', 1.4, '4/2013', 2013, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-vii/14-tsi-122-comfortline-bmt-5d/6828925', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7023743', 'VW', 'Golf VII', '1,4 TSi 150 Highline DSG 5d', 1.4, '7/2017', 2017, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-vii/14-tsi-150-highline-dsg-5d/7023743', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6986099', 'VW', 'Golf Sportsvan', '1,4 TSi 125 Comfortline DSG BMT 5d', 1.4, '10/2014', 2014, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-sportsvan/14-tsi-125-comfortline-dsg-bmt-5d/6986099', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7061220', 'VW', 'Up!', '1,0 MPi 60 Move BMT 5d', 1, '11/2016', 2016, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-mpi-60-move-bmt-5d/7061220', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7015491', 'VW', 'Passat', '1,5 TSi 150 Comfortline Premium Variant DSG 5d', 1.5, '1/2019', 2019, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/passat/15-tsi-150-comfortline-premium-variant-dsg-5d/7015491', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7005240', 'VW', 'Polo', '2,0 GTi DSG 5d', 2, '2/2023', 2023, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/20-gti-dsg-5d/7005240', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6986025', 'VW', 'T-Roc', '1,0 TSi 115 Style 5d', 1, '10/2018', 2018, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/10-tsi-115-style-5d/6986025', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7015449', 'VW', 'Tiguan', '2,0 TSi 220 Highline DSG 4Motion 5d', 2, '9/2017', 2017, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/tiguan/20-tsi-220-highline-dsg-4motion-5d/7015449', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7015446', 'VW', 'Polo', '1,0 TSi 115 Highline DSG 5d', 1, '10/2020', 2020, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/10-tsi-115-highline-dsg-5d/7015446', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7061207', 'VW', 'Polo', '1,2 TSi 90 Trendline 3d', 1.2, '3/2014', 2014, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/12-tsi-90-trendline-3d/7061207', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6862370', 'VW', 'T-Roc', '1,5 TSi 150 Style DSG 5d', 1.5, '3/2021', 2021, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/15-tsi-150-style-dsg-5d/6862370', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6874733', 'VW', 'Up!', '1,0 TSi 90 High Up! BMT 5d', 1, '11/2016', 2016, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-tsi-90-high-up-bmt-5d/6874733', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7051599', 'VW', 'T-Roc', '1,5 eTSi 150 R-line DSG 5d', 1.5, '10/2026', 2026, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/15-etsi-150-r-line-dsg-5d/7051599', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7033508', 'VW', 'Touran', '1,5 TSi 150 Comfortline+ DSG 7prs 5d', 1.5, '7/2021', 2021, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/touran/15-tsi-150-comfortline-dsg-7prs-5d/7033508', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7051596', 'VW', 'T-Roc', '1,5 TSi 150 Style DSG 5d', 1.5, '4/2022', 2022, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/15-tsi-150-style-dsg-5d/7051596', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6847331', 'VW', 'Golf VIII', '1,5 TSi 130 1st Edition 5d', 1.5, '4/2020', 2020, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-viii/15-tsi-130-1st-edition-5d/6847331', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7037564', 'VW', 'Polo', '1,0 TSi 95 Life 5d', 1, '10/2023', 2023, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/10-tsi-95-life-5d/7037564', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7051545', 'VW', 'Up!', '1,0 MPi 60 Take Up! BMT 3d', 1, '10/2016', 2016, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-mpi-60-take-up-bmt-3d/7051545', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6985932', 'VW', 'Tiguan', '1,4 TSi 150 Comfortline DSG 4Motion 5d', 1.4, '8/2018', 2018, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/tiguan/14-tsi-150-comfortline-dsg-4motion-5d/6985932', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6981934', 'VW', 'T-Roc', '1,5 TSi 150 Sport DSG 5d', 1.5, '7/2020', 2020, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/15-tsi-150-sport-dsg-5d/6981934', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7042096', 'VW', 'Polo', '1,0 TSi 110 Style DSG 5d', 1, '9/2023', 2023, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/10-tsi-110-style-dsg-5d/7042096', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7051477', 'VW', 'T-Roc', '1,0 TSi 115 Style 5d', 1, '8/2019', 2019, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/10-tsi-115-style-5d/7051477', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6879600', 'VW', 'Golf I', '1,6 Cabriolet 2d', 1.6, '1/1985', 1985, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-i/16-cabriolet-2d/6879600', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7033326', 'VW', 'T-Roc', '1,5 eTSi 150 R-line DSG 5d', 1.5, '5/2026', 2026, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/15-etsi-150-r-line-dsg-5d/7033326', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7061150', 'VW', 'Up!', '1,0 MPi 65 5d', 1, '12/2020', 2020, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-mpi-65-5d/7061150', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7033296', 'VW', 'Polo', '2,0 GTi DSG 5d', 2, '11/2022', 2022, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/20-gti-dsg-5d/7033296', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7023480', 'VW', 'Up!', '1,0 60 Take Up! BMT 3d', 1, '4/2015', 2015, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-60-take-up-bmt-3d/7023480', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7015208', 'VW', 'Up!', '1,0 MPi 60 Move Up! BMT 5d', 1, '10/2019', 2019, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/up/10-mpi-60-move-up-bmt-5d/7015208', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6942663', 'VW', 'Golf VII', '1,4 TSi 122 Comfortline Variant BMT 5d', 1.4, '12/2013', 2013, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-vii/14-tsi-122-comfortline-variant-bmt-5d/6942663', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('6967252', 'VW', 'Golf VII', '1,5 TSi 130 Comfortline 5d', 1.5, '7/2019', 2019, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-vii/15-tsi-130-comfortline-5d/6967252', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7015159', 'VW', 'T-Roc', '1,5 TSi 150 Sport DSG 5d', 1.5, '8/2021', 2021, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/15-tsi-150-sport-dsg-5d/7015159', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7051398', 'VW', 'T-Roc', '1,5 TSi 150 R-line DSG 5d', 1.5, '2/2022', 2022, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-roc/15-tsi-150-r-line-dsg-5d/7051398', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7033243', 'VW', 'Passat', '1,4 TSi 150 R-line Variant DSG BMT 5d', 1.4, '2/2018', 2018, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/passat/14-tsi-150-r-line-variant-dsg-bmt-5d/7033243', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7055702', 'VW', 'Golf VI', '1,6 Comfortline 5d', 1.6, '2/2009', 2009, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/golf-vi/16-comfortline-5d/7055702', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7009707', 'VW', 'Polo', '1,0 TSi 110 R-line DSG 5d', 1, '7/2023', 2023, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/10-tsi-110-r-line-dsg-5d/7009707', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7060929', 'VW', 'T-Cross', '1,5 TSi 150 Style Team DSG 5d', 1.5, '5/2021', 2021, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/t-cross/15-tsi-150-style-team-dsg-5d/7060929', FALSE);
INSERT INTO cars (carid, make, model, model_variant, displacement, registration, year, fuel, link, sold) VALUES ('7014989', 'VW', 'Polo', '1,0 TSi 95 Comfortline 5d', 1, '3/2018', 2018, 'Benzin', 'https://www.bilbasen.dk/brugt/bil/vw/polo/10-tsi-95-comfortline-5d/7014989', FALSE);
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7052073', '2026-11-21', 159800, 149000, 'AFT. RÆK 1.500 KG. - DK PAKKE

Highlights:
- 2020 model
- Adaptiv fartpilot
- Bakkamera
- Varme i sæder & rat
- Parkeringssensor for & bag m. visuel visning
- DAB radio
- FULL LED lygter
- Fjernlysassistent
- Digitalt cockpit

Eksteriør:
17" org. alufælge, el-klapbare sidespejle m/varme, tågelygter, LED kørelys, FULL LED forlygter, LED baglygter, blanke tagrælings & rudelister, mørktonede ruder i bag, aftageligt træk 1.500 kg., lakering "Pure White" med sort kontrast-tag.

Interiør:
Kørecomputer, digitalt cockpit, bagagerumsdækken, variabel bagagerumsbund, multifunktionsrat, læderrat, mørkt del-læderindtræk, sportssæder, højdejust. forsæder med justerbar lændestøtte, splitbagsæde, ambiente belysning, midterarmlæn, kopholder, interiørlister i blankgrå.

Komfort:
Automatgear, ratgearskifte, varme i rat, køl i handskerum, fjernb. centrallås i nøgler, adaptiv fartpilot, fartbegrænser, 2 zone klima, aut. nedbl. bakspejl, udv. temp. måler, 3 trins sædevarme, 4x el-ruder, automatisk start/stop, elektrisk parkeringsbremse inkl. hill-hold assist.

Multimedia:
DAB+ radio m. ratbet., navigation via Carplay, håndfrit til mobil, musikstreaming via bluetooth, Android Auto & Apple Carplay, integreret CD, SD kortlæser, USB tilslutning.

Sikkerhed:
Regnsensor, bakkamera, parkeringssensor (bag) & parkeringssensor (for) m. visuel visning, dæktryksmåler, træthedsregistrering, isofix, automatisk lys, fjernlysassistent, 6 airbags, esp, vognbaneassistent, blindvinkelsassistent, automatisk nødbremsesystem, auto hold, automatisk nødassistent, udkørselsassistent.

Om denne bil:
Rigtig flot & velholdt VW T-ROC i den højt udstyret Sport version & i flot farvesammensætning - "Pure White" med sort kontrast-tag & mørktonede ruder fra fabrik.
Bilen har en flot servicehistorik & er født med aft. træk til 1.500 kg.
Her får man virkelig meget bil for pengene & samtidig en økonomisk bil der kører hele 20,4 km./l. ved blandet kørsel & kun koster 800 kr. i halvårlig ejerafgift.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/81acf53c-7eb4-4b62-8f98-2d98ba053d09.jpg?class=S400X400', 'Næstved', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6996342', '2026-11-21', 85000, 208000, 'Nedsat Udsalgspris:
Samme fantastiske pris, blot en bedre pris til kunden.

VW Passat R-Line 2.0 211 HK Variant | Fuld Servicebog | Nysynet | Tandrem Skiftet

⭐ Fremhævede højdepunkter
✔ 211 HK motor
✔ R-Line
✔ DSG automatgear
✔ Fuld servicebog
✔ Fuld serviceret hos VW Risskov
✔ Leveres nysynet
✔ Tandrem udskiftet for kun 25.000 km siden hos VW
✔ Rustbeskyttet
✔ Panoramasoltag
✔ Stor og rummelig stationcar
✔ Flot R-Line kabine og udvendigt design

🌟 Udstyr
* DSG automatgear
* R-Line
* Navigation
* Climatronic klimaanlæg
* Sædevarme
* Parkeringssensorer
* Parkeringsassistent
* Multifunktionsrat i læder
* R-Line sportsrat
* Fartpilot
* Start/stop
* Elektrisk parkeringsbremse
* Auto Hold
* El-ruder
* El-spejle
* Centrallås
* Kørecomputer
* Multifunktionsdisplay
* Radio/CD
* Bluetooth/telefon
* AUX/Media
* ISOFIX
* Letmetalfælge
* Tagræling
* Tonede ruder
* Splitbagsæde
* Panoramasoltag
* M.M.

✅ Bilens stand

Denne VW Passat R-Line fremstår rigtig flot og velholdt. Bilen er fuld serviceret hos VW Risskov og har naturligvis fuld servicebog.

Tandremmen er udskiftet hos VW for blot 25.000 km siden, hvilket er en stor fordel og giver ekstra tryghed for den kommende ejer. Bilen er desuden rustbeskyttet og leveres nysynet.

Med 211 HK, DSG automatgear, R-Line udstyr og den store stationcar-kabine får man her en både komfortabel, veludstyret og køreglad Passat, der er oplagt til både hverdag og lange ture.

ℹ️ Bemærk

Nummerplader koster 1.480 kr.

Finasering:
Vi tilbyder også finasering over en periode på op til 96 måneder
⸻

Om os – Svane Biler

Hos Svane Biler sætter vi en ære i trygge og gennemsigtige bilhandler. Vi har altid et bredt udvalg af biler på vores plads på Egsagervej 4, 8230 Åbyhøj, hvor vi gerne fremviser biler og rådgiver efter aftale – naturligvis med mulighed for prøvetur.

Alle vores biler gennemgår et grundigt eftersyn på værksted inden salg og leveres typisk nysynet og nyserviceret. Vi anvender godkendt FDM-slutseddel for at sikre en professionel og tryg handel.

Vi har kunder fra hele landet og tilbyder også levering direkte til din adresse efter nærmere aftale.

Åbningstider: Alle ugens dage kl. 09.00–18.00 (efter aftale).

📧 Kontakt@svanebiler.dk
📞 55 55 70 70 eller 28 97 75 70', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/f7ef1dd5-9ccb-4b86-93ed-1ebaffe3705d.jpeg?class=S400X400', 'Åbyhøj', 'Østjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6862734', '2026-11-21', 289995, 12000, 'FINANSIERING 20% UDBETALING: 3.200, - MDR. YDELSE 💰

🍀 Bemærk! Kun kørt 12.000km! 🍀

HIGHLIGHTS:

🟢 1 Ejer !
🟢 Alle service Overholdt  
🟢 Adaptiv fartpilot 🚓 ↔🚓
🟢 R-Line
🟢 Aftageligt træk
🟢 **Undervognsbehandlet – ekstra beskyttelse mod rust og slid**
🟢 Ambiente lyspakke
🟢 Matrix LED forlygter 🔦
🟢 18" alu fælge
🟢 Ratgearskifte 🏎
🟢 Parkeringssensor for og bag🔉
🟢 Front assist
🟢 Regnsensor
🟢 Kø assistent
🟢 Vognbaneassistent
🟢 IQ.Drive føreassistance
🟢 Lyssensor
🟢 Bakkamera📷
🟢 Vognbaneskiftassistent
🟢 2 zone klimaanlæg♨❄
🟢 Attention assist
🟢 USB tilslutning 📱
🟢 Sædevarme i forsæder♨
🟢 Bluetooth 📱📲
🟢 Multifunktionsrat
🟢 4 x El ruder

GENERELT OM SSH BILER:

✅ Vi er autoriseret af SKAT som motorkontor, så du kan få din nye bil med hjem med det samme!

💰 Lån uden udbetaling og betal først fra næste måned

Vi kan tilbyde nogle af markedets mest attraktive finansieringsmuligheder via Santander, Nordea og AL-Finans – med og uden udbetaling.

🔧 Mekanisk garanti sælges til vores biler via AutoConcept, CarGarantie eller Fragus – fra kun 4.500, -!

📞 Venligst ring til os inden ankomst på 93 10 50 50, bilen kan være solgt i mellemtiden.

🌐 SE FLERE BILER PÅ WWW.SSH-BILER.DK

ALLE FUNKTIONER OG TILBEHØR:

kørecomputer, bagagerumsdækken, multifunktionsrat, læderrat, stofindtræk, sportssæder, højdejust. førersæde, højdejust. forsæder, justerbar lændestøtte, alufælge, 18" alufælge, el-sidespejle, el-sidespejle m/varme, el-klapbare sidespejle, el-klapbare sidespejle m/varme, led kørelys, fuld led forlygter, matrix led forlygter, adaptive forlygter, led baglygter, tagræling, dynamisk blinklys i bag, mørktonede ruder i bag, træk, aftageligt træk, automatgear, ratgearskifte, varme i rat, fuldaut. klima, 2 zone klima, centrallås, fjernb. centrallås, nøglefri adgang, nøglefri tænding, fartpilot, adaptiv fartpilot, aut. nedbl. bakspejl, adaptiv fartpilot med kø-assistent, udv. temp. måler, sædevarme, el-ruder, 4x el-ruder, automatisk start/stop, el betjent bagklap, elektrisk parkeringsbremse, cd/radio, dab radio, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, usb-c tilslutning, regnsensor, bakkamera, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, skiltegenkendelse, isofix, automatisk lys, db. airbags, 7 airbags, airbag, antispin, esp, vognbaneassistent

Oplysninger fra DMR: 4KF Tonede ruder, bag, Climatronic, 2PP Multifunktionslæderrat, Ambientebelysning, LED forlygter, Wireless App-Connect, Side Assist, 18" Alufælge , 7J2 Digitalt Cockpit, Emergency Assist, 4E6 Tagrælling i sølv, IQ.Drive pakke med Travel assist, Pedaler i børstet stål, Sort Taghimmel, R-Line for- og bagkofanger, Sport-komfort forsæder, W26 DK PAKKE, 0Q0Q Pure hvid, PAV Aftageligt træk, PXC IQ Light Matrix LED forlygter, ambiente belysning, områdebelysning', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/2b72e002-da28-4c9d-bb3a-1dd5072b0f80.jpg?class=S400X400', 'Kastrup', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7015760', '2026-11-21', 144900, 92000, '✅ 0% udbetaling
✅ Finansiering fra kun 2.200 kr. pr. måned
✅ En lav månedlig ydelse – og du er godt kørende

✍ Køb nu, betal først til næste måned ved lån uden udbetaling
Lån med eller uden udbetaling
✔️ Finansiering via Santander, AL-Finans
Hurtig sagsbehandling, få bilen med hjem samme dag.

HIGHLIGHTS:

🟢 Adaptiv fartpilot
🟢 Aftageligt anhængertræk
🟢 Bakkamera
🟢 Parkeringssensor for og bag
🟢 Blindvinkelassistent
🟢 Vognbaneassistent
🟢 Front Assist med City-nødbremse
🟢 Sædevarme i forsæder
🟢 Multifunktionslæderrat
🟢 Automatisk nedblændeligt bakspejl
🟢 Elektrisk indklappelige sidespejle
🟢 Opvarmede sidespejle
🟢 Mørktonede bagruder
🟢 LED-baglygter
🟢 Lændestøtte i forsæder
🟢 Højdejusterbare forsæder
🟢 Tagræling i sort
🟢 16" letmetalfælge
🟢 DK Komfortpakke
🟢 Vinterpakke
🟢 MirrorLink
🟢 Træthedsregistrering

GENERELT OM SSH BILER:
✅ Vi er autoriseret af SKAT som motorkontor, så du kan få din nye bil med hjem med det samme.

💰Lån uden udbetaling og betal først fra næste måned.

Vi kan tilbyde nogle af markedets mest attraktive finansieringsmuligheder via Santander, Nordea og AL-Finans med og uden udbetaling.

🔧 Mekanisk garanti sælges til vores biler via AutoConcept, CarGarantie eller Fragus, fra kun 4.500 kr.

📞 Venligst ring til os inden ankomst på 93 10 50 50, bilen kan være solgt i mellemtiden.

🌐 SE FLERE BILER PÅ WWW.SSH-BILER.DK, kørecomputer, dobbelt bagagerumsbund, multifunktionsrat, højdejust. forsæder, læderrat, mørk loftbeklædning, splitbagsæde, højdejust. førersæde, bagagerumsdækken, stofindtræk, alufælge, 16" alufælge, el-sidespejle m/varme, tagræling, led baglygter, led kørelys, tågelygter, el-sidespejle, el-klapbare sidespejle m/varme, mørktonede ruder i bag, aftageligt træk, automatgear, el-ruder, sædevarme, 4x el-ruder, udv. temp. måler, aut. nedbl. bakspejl, centrallås, fjernb. centrallås, adaptiv fartpilot, dab+ radio, musikstreaming via bluetooth, usb-c tilslutning, android auto, dab radio, håndfrit til mobil, apple carplay, parkeringssensor (for), dæktryksmåler, automatisk lys, db. airbags, airbag, parkeringssensor (bag), 2 zone klima, 8 airbags, esp, antispin, auto hold', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/2b72e002-da28-4c9d-bb3a-1dd5072b0f80.jpg?class=S400X400', 'Kastrup', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6966555', '2026-11-21', 219900, 109000, '2021 VW Golf 1,5 eTSi 150hk. R-Line Variant DSG 

Eneste Golf VIII R-Line Variant til salg i Danmark. Her får du en rummelig og velkørende familie stationcar med et ekstra flot R-Line udstyrsniveau.

Fremhævet udstyr:
✔️ Adaptiv fartpilot
✔️ Bakkamera inkl. parkeringssensor for/bag
✔️ R-Line alcantara sportssæder
✔️ R-Line sportslæderrat
✔️ Fuld LED forlygter med automatisk fjernlys
✔️ Aftageligt anhængertræk til 1.500 kg.
✔️ 18” Bergamo alufælge
✔️ Sædevarme og varme i rat
✔️ 3 zone klimaanlæg
✔️ Ambiente belysning
✔️ Digitalt cockpit
✔️ Apple CarPlay / Android Auto
✔️ Trådløs mobiloplader
✔️ Nøglefri betjening
✔️ Blindvinkelsassistent
✔️ Vognbaneassistent
✔️ Sort himmel
✔️ Mørktonede ruder bag

🚗 FINANSIERING MED OG UDEN UDBETALING 🚗
Vi hjælper med et skræddersyet tilbud, som matcher dit bilbudget.
Advarsel: Det koster penge at låne penge.

🟢 100% Autotjek forhandler og dermed mulighed for garantiforsikring og brugtbiltest - ekstra tryghed i dit bilkøb.

📍Bilen er klar til fremvisning/prøvekørsel. Kontakt os venligst for aftale på telefon 30 25 30 56 eller mail salg@storm-auto.dk

Andet udstyr: kørecomputer, digitalt cockpit, bagagerumsdækken, multifunktionsrat, læderrat, alcantaraindtræk, højdejust. førersæde, højdejust. forsæder, sportssæder, splitbagsæde, mørk loftbeklædning, ambiente belysning, alufælge, 18" alufælge, el-sidespejle, el-sidespejle m/varme, el-klapbare sidespejle, el-klapbare sidespejle m/varme, led kørelys, fuld led forlygter, automatisk lys, fjernlysassistent, mørktonede ruder i bag, tagræling, træk, aftageligt træk, automatgear, aircondition, fuldaut. klima, 3 zone klima, centrallås, fjernb. centrallås, nøglefri adgang, nøglefri tænding, fartpilot, adaptiv fartpilot, aut. nedbl. bakspejl, udv. temp. måler, sædevarme, el-ruder, 4x el-ruder, trådløs mobilopladning, dab radio, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, usb-c tilslutning, alarm, airbag, esp, regnsensor, bakkamera, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, auto hold, vognbaneassistent, blindvinkelsassistent, isofix, varme i rat', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/863fd2cd-17e6-4d49-839b-8168132e8c5d.jpg?class=S400X400', 'Herning', 'Vestjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7037951', '2026-11-21', 169900, 167000, 'kørecomputer, bagagerumsdækken, multifunktionsrat, læderrat, delalcantaraindtræk, højdejust. forsæder, el komfortsæder, splitbagsæde, integrerede rullegardiner, integrerede børnesæder, ambiente belysning, alufælge, 19" alufælge, el-soltag, glastag, el-klapbare sidespejle m/varme, led kørelys, kurvelys, tågelygter, adaptive forlygter, led baglygter, tagræling, fuld led forlygter, mørktonede ruder i bag, automatgear, ratgearskifte, varme i rat, køl i handskerum, centrallås, fjernb. centrallås, nøglefri tænding, nøglefri adgang, aut. nedbl. bakspejl, sædevarme, el betjente døre, soft-close døre, 3 zone klima, navigation, håndfrit til mobil, apple carplay, android auto, musikstreaming via bluetooth, sd kortlæser, aux tilslutning, usb-a tilslutning, regnsensor, bakkamera, parkeringssensor (for), parkeringssensor (bag), dæktryksmåler, skiltegenkendelse, automatisk lys, lygtevasker, træthedsregistrering, isofix, fjernlysassistent, esp, antispin, automatisk nødbremsesystem, stemmebetjening, auto hold', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/f0c273c8-4cb4-4c70-b8e2-c5b86b0ad737.jpeg?class=S400X400', 'Haderslev', 'Syd- og Sønderjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7015734', '2026-11-21', 44990, 207056, 'aircondition, fjernb. centrallås, el-ruder, højdejust. førersæde, bagagerumsdækken, dobbelt bagagerumsbund, splitbagsæde, tågelygter, el-sidespejle, cd/radio, isofix, automatisk nødassistent, esp, el betjent bagklap, læderrat, fastmonteret træk (som cykelstativ), håndfrit til mobil, navigation, aux tilslutning, udv. temp. måler, alufælge

Stort udvalg i VW up, Skoda Citigo og Seat Mii til priser fra 27.000 kr. , 3 dørs og 5 dørs, mere end 15 stk på lager

Åbningstider (ring inden du kommer, vi er nogle gange på værkstedet):
Hverdage 12-18
Lørdag lukket 
Søndag 12-15
Andre tider efter forudgående aftale
Tlf 44910999

Vi er pladeoperatør, nummerplader koster 1.380.- du er også velkommen til at købe plader, hvis du har købt bilen et andet sted.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/77f8dce6-888f-45ab-8c3c-cb250b79f466.jpeg?class=S400X400', 'Herlev', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6894585', '2026-11-21', 59900, 127300, '✅ Navigation
✅ Sædevarme
✅ Aircondition
✅ Automatisk Start/stop

ALLE LEVERINGSOMK. ER INKL. I PRISEN
⭐️ Attraktiv finansiering tilbydes uden udbetaling ⭐️

- Bluetooth til musik og håndfri
- Aux og USB
- Økonomisk bil 
- Isofix i bagsæderne


kørecomputer, bagagerumsdækken, højdejust. førersæde, el-sidespejle, tågelygter, aircondition, fjernb. centrallås, centrallås, udv. temp. måler, sædevarme, el-ruder, automatisk start/stop, cd/radio, navigation, musikstreaming via bluetooth, håndfrit til mobil, usb-a tilslutning, aux tilslutning, dæktryksmåler, 4 airbags, airbag, automatisk nødbremsesystem, Forbehold for tastefejl.

⭐️ Bilen leveres nysynet og nyserviceret ⭐️

Mulighed for tilkøb af vinterhjul 

ÅBNINGSTIDER I SALGSAFDELINGEN:
👉 Mandag - Torsdag: 07:30 - 16:00
👉 Fredag: 07.30 – 14.00
ELLERS EFTER AFTALE.

Kontakt os på tlf. eller mail
Tlf.: 86 48 83 77 (tast 3)
Mail: kontakt@norddjursauto.dk

🛡️ Få ro i maven – mulighed for tilkøb af udvidet brugtvognsgaranti. Spørg os for at høre nærmere.

Vi er nummerpladeoperatør – det er derfor muligt at tage bilen med hjem samme dag, også i weekenden.

Vi tager naturligvis alle biler i bytte.

Vi glæder os til at byde dig velkommen hos Norddjurs Auto & Marine i Ørsted. 🤝', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/146d692d-9549-4033-ac11-10113daaffd9.jpeg?class=S400X400', 'Ørsted', 'Østjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6830578', '2026-11-21', 189800, 110000, 'automatgear, 2 zone klima, navigation, adaptiv fartpilot, alcantaraindtræk, el indst. førersæde, massage i førersæde, sædevarme, apple carplay, android auto, musikstreaming via bluetooth, håndfrit til mobil, dab radio, usb-a tilslutning, aux tilslutning, regnsensor, skiltegenkendelse, vognbaneassistent, parkeringssensor (for), parkeringssensor (bag), bakkamera, w56 dk led pakke, træthedsregistrering, fjernb. centrallås, nøglefri tænding, køl i handskerum, 4x el-ruder, el-klapbare sidespejle m/varme, 16" alufælge, bagagerumsdækken, multifunktionsrat, læderrat, kørecomputer, splitbagsæde, tagræling, automatisk start/stop, isofix, automatisk lys, automatisk nødbremsesystem, 6 airbags, esp, dæktryksmåler, digitalt cockpit, tågelygter m. kurvelys m.m. Gerne finansiering, Ring for prøvetur - tlf 51625485', 'Forhandler', NULL, 'Hvidovre', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7015698', '2026-11-21', 159800, 105000, '🏁 Adaptiv fartpilot
🏁 Apple Carplay / Android Auto
🏁 Helårsdæk
🏁 Tidligere undervogns-behandlet
🏁 Limestone gråmetallic

2 zone klima, 17" alufælge, Multifunktions-læderrat, Sportssæder, Højdejust. forsæder, Splitbagsæde, Fjernb. centrallås, 4 x el-ruder, Sædevarme, Aut. nedbl. bakspejl, Ratgearskifte, DAB+ radio, Isofix, Antispin, Auto hold, Regnsensor, Parkeringssensor (for/bag), 6 airbags, ESP, Automatisk lys, Mørk loftbeklædning, Kørecomputer, El-sidespejle m/varme, Tågelygter, Mørktonede ruder i bag, Midterarmlæn, Undervogn, adaptiv Sport, Ambientebelysning, …

💵💵💵 Kom og få et attraktivt finansieringstilbud via Volkswagen Finans', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/44f45be7-5b6c-4c9c-bccc-4ef0af9a3569.jpeg?class=S400X400', 'Fredericia', 'Syd- og Sønderjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7037857', '2026-11-21', 159999, 110000, 'NYHED! NYHED! NYHED!

Få nu minimum 10.000,- i skrotpræmie for din gamle bil, og brug pengene som en del af udbetalingen til din nye bil

Når du vælger at købe en bil hos KRAFT BILER og samtidig finansierer den gennem os, får du netop nu minimum 10.000 kroner for din gamle bil.


Highlights:
● automatgear
● adaptiv fartpilot
● navigation via apple carplay/ andr. auto
● klima og sædevarme
● radio m. touch skærm og Bluetooth
● Multifunktionsrat
● Automatisk lys
● P-sensor for og bag
● Bakkamera
● Synet 18.11.2026

__________________________________________________________
Komplet Udstyrsliste

kørecomputer, bagagerumsdækken, multifunktionsrat, læderrat, stofindtræk, højdejust. forsæder, splitbagsæde, 15" alufælge, el-sidespejle m/varme, automatgear, centrallås, fjernb. centrallås, udv. temp. måler, 4x el-ruder, sædevarme, 2 zone klima, adaptiv fartpilot, android auto, apple carplay, dab radio, musikstreaming via bluetooth, usb-c tilslutning, regnsensor, parkeringssensor (bag), parkeringssensor (for), bakkamera, isofix, airbag, automatisk lys, stemmebetjening, esp.

__________________________________________________________
ÅBNINGSTIDER – SALGSAFDELING. ALLE HVERDAGE: 09.00–17.00. LØRDAG OG SØNDAG: 11.00–16.00

HOS KRAFT BILER FÅR DU MERE END BARE EN BILHANDEL:

✔️ FLEKSIBEL FINANSIERING – MED VALGFRI UDBETALING (FRA 0 KR.)
MEDBRING MITID – VI HJÆLPER MED ANSØGNINGEN.

✔️ KØR HJEM SAMME DAG
KONTAKT OS FOR KRAFT KØREKLAR: DVS. LEVERING PÅ 30 MIN.

✔️ UDVIDET GARANTI
MULIGHED FOR TILKØB AF UDVIDET GARANTI.

✔️ BILLIG KASKOFORSIKRING
FÅ FØRSTE MÅNED GRATIS.

✔️ TILKØB SERVICEAFTALE INKL. HJULSKIFTE.
MULIGHED FOR UDVIDELSE TIL REPARATIONSAFTALE.

✔️ KØB EKSTRAUDSTYR FRA EGET VÆRKSTED
VINTERHJUL, UNDERVOGNSBEHANDLING M.M.

✔️ VI TAGER ALLE BILER I BYTTE
UANSET MÆRKE, MODEL, ALDER OG STAND. FÅ EN VURDERING HOS OS – ELLER LAV EN ONLINE VURDERING PÅ WWW.KRAFTBILER.DK 👋

TAL MED EN AF VORES DYGTIGE SÆLGERE – VI TAGER UDGANGSPUNKT I DINE BEHOV.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/2baea4d7-8889-447a-937e-756a7c2869be.jpg?class=S400X400', 'Fredericia', 'Syd- og Sønderjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7061246', '2026-11-21', 59900, 233000, 'Hos Bilhuset Marslev har vi nu fornøjelsen af at udbyde denne særdeles flotte og velkørende VW Polo 1.2 TSI med det populære 7-trins DSG-automatgear.
Km:233000

Udstyr:
, kørecomputer, bagagerumsdækken, stofindtræk, alufælge, vinterhjul, el-sidespejle, el-sidespejle m/varme, fjernb. centrallås, udv. temp. måler, sædevarme, el-ruder, fuldaut. klima, fast hastighed, håndfrit til mobil, dab radio, aux tilslutning, regnsensor, dæktryksmåler, airbag, esp

For yderligere information ring på tlf:60620393

BEMÆRK KØRETØJET LEVERES NYSYBET SAMT NYSERVICERET INKL NUMMERPLADER', 'Forhandler', NULL, 'Marslev', 'Fyn');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7005383', '2026-11-21', 199800, 184000, 'TOPUDSTYRET - SERVICE OVERHOLDT HOS VW - EL-SVINGBRAT TRÆK 2.000 KG.

Fabriksmonteret ekstraudstyr:
WPA - Bakkamera & parkeringsassistent
W24 - DK navigationspakke
PXE - LED MID forlygter inkl. dynamisk kurvelys
PXE - Dynamisk fjernlysassistent
79D - Kø assistent inkl. emergency assist
ZMF- Navigation Discover PRO
PE1 - Nøglefri betjening
PE1 - El-bagklap m. easy-open
WIR - R-line interiør & eksteriør pakke
P14 - El-sammenklappelige spejle
PSF - Sports undervogn
X3 - Indium Grey

Servicehistorik hos Volkswagen:
D. 18/02-2020 v. 27.088 km.
D. 16/02-2021 v. 45.280 km.
D. 07/09-2021 v. 56.379 km.
D. 24/02-2022 v. 68.644 km.
D. 23/08-2022 v. 84.215 km.
D. 09/03-2023 v. 99.194 km.
D. 18/10-2023 v. 117.273 km.
D. 04/03-2024 v. 123.900 km.
D. 04/03-2025 v. 144.365 km.

Eksteriør:
19" org. alufælge, el-klapbare sidespejle m/varme, tågelygter, LED kørelys, adaptive LED MID forlygter, dynamisk kurvelys, LED baglygter, blanke tagrælings & rudelister, mørktonede ruder i bag, svingbart træk (elektrisk) 2.000 kg., komplet R-Line eksteriør, metallak "Indium Grey".

Interiør:
Kørecomputer, digitalt cockpit m. kortvisning, bagagerumsdækken, multifunktionsrat, læderrat, komplet mørkt del-læderindtræk, R-line sportssæder, højdejust. forsæder med justerbar lændestøtte, splitbagsæde, mørk loftbeklædning, ambiente belysning, komplet R-Line interiør, midterarmlæn, kopholder, armlæn i carbonlook, klapborde bagsæder.

Komfort:
Automatgear, ratgearskifte, fjernb. centrallås i nøgler, nøglefri adgang, nøglefri tænding, adaptiv fartpilot med kø-assistent, fartbegrænser, aut. nedbl. bakspejl, udv. temp. måler, 3 trins sædevarme, 4x el-ruder, automatisk start/stop, el betjent bagklap m. easy-open, elektrisk parkeringsbremse inkl. hill-hold, 3 zone klima-anlæg, drive mode settings.

Multimedia:
Org. cd/radio m. ratbet., navigation Discover PRO, håndfrit til mobil, musikstreaming via bluetooth, Android Auto & Apple Carplay, SD kortlæser, USB tilslutning, AUX tilslutning.

Sikkerhed:
Regnsensor, automatisk parkeringssystem, bakkamera, parkeringssensor (bag) & parkeringssensor (for) m. visuel visning, dæktryksmåler, træthedsregistrering, skiltegenkendelse, skiltevisning, isofix, lygtevasker, automatisk lys, dynamisk fjernlysassistent, 6 airbags, esp, vognbaneassistent, blindvinkelsassistent, automatisk nødbremsesystem, auto hold assist.

Om denne bil:
Absolut topudstyret Tiguan med komplet R-Line interiør & eksteriør fra fabrikken samt en ekstraudstyrsliste med alt fra den store navigation til de intelligente LED lygter.
Bilen har haft samme ejer siden 2019, der har passet bilen særdeles flittigt hos Volkswagen med serviceeftersyn & fremstår overalt i en flot samt velholdt stand.
Bemærk bilen er med 4-hjulstræk & må trække 2.000 kg.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/81acf53c-7eb4-4b62-8f98-2d98ba053d09.jpg?class=S400X400', 'Næstved', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7033767', '2026-11-21', 84900, 91000, '🚗 VW UP! 1,0 MPI 60 MOVE UP! – AUTOMATGEAR, CLIMATRONIC OG MASSER AF KOMFORT! 🚗

Leder du efter en smart, økonomisk og veludstyret bybil? Så se denne flotte VW up! med automatgear, klimaanlæg, sædevarme og en masse lækkert udstyr! Her får du en kompakt bil, der er nem at parkere, behagelig at køre og perfekt til både bykørsel og pendling. En rigtig attraktiv lille bil med overraskende meget komfort! 🤩

🔝 UDSTYRSHIGHLIGHTS ✨

⚙️ AUTOMATGEAR

❄️ CLIMATRONIC – AUTOMATISK KLIMAANLÆG

🔥 SÆDEVARME I FORSÆDER

🛑 AUTOMATISK NØDBREMSE

📱 COMPOSITION PHONE RADIO MED MOBILTELEFONTILSLUTNING

🧭 MAPS + MORE SMARTPHONEHOLDER

🌧️ REGNSENSOR

💡 AUTOMATISK LYS MED COMING/LEAVING HOME FUNKTION

🛞 MULTIFUNKTIONSRAT I LÆDER

🪞 EL-JUSTERBARE OG OPVARMEDE SIDESPEJLE

🌫️ TÅGELYGTER MED DREJELYS

🎵 6 HØJTTALERE OG USB-TILSLUTNING

🚪 5 DØRE – PRAKTISK OG NEM INDSTIGNING

🧳 JUSTERBAR BAGAGERUMSBUND

🔐 FJERNBETJENT CENTRALLÅS

🧡 Kundeløfter – din tryghed hos Autocentralen

Vi tilbyder vores kunder den absolut største tryghed i en bilhandel:

👍 REDRIVE - Alle vores biler har gennemgået en kosmetisk og teknisk klargøring og gennemgået på en lang række kontrolpunkter inden køb og levering

👍 FINANSIERING - Vi tilbyder fast- og variabel rente, med- og uden udbetaling, kort- eller lang løbetid… Kort og godt vi tilpasser finansieringen dine ønsker og behov

👍 FORSIKRING - Vi arbejder sammen med mange af de bedste forsikringsselskaber og tilbyder en forsikringsløsning, hvor prisen er lav – og dækningen god!

👍 SERVICEAFTALE - Ønsker du serviceaftale så tilbyder vi flere forskellige løsninger – alt afhængig af bilen og dine ønsker

👍 FRAGUS AUTODRIVE - Ønsker du mere end købelovens bestemmelser, så har vi mulighed for at tilbyde dig yderligere dækninger, således du trygt kan køre i bilen i mange år

Se yderligere omkring denne fantastiske bil nedenfor. Kontakt os og hør mere – eller endnu bedre kom forbi og oplev bilen!, bagagerumsdækken, dobbelt bagagerumsbund, multifunktionsrat, læderrat, stofindtræk, højdejust. førersæde, splitbagsæde, el-sidespejle, el-sidespejle m/varme, led kørelys, kurvelys, automatgear, centrallås, fjernb. centrallås, sædevarme, el-ruder, automatisk start/stop, fuldaut. klima, håndfrit til mobil, regnsensor, dæktryksmåler, automatisk lys, airbag, 4 airbags, antispin, esp, automatisk nødbremsesystem', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/9ed0f7c3-7bda-426b-b58d-6fef60dc93b9.jpeg?class=S400X400', 'Ishøj', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7037808', '2026-11-21', 259900, 90000, '🚘 Super fin VW Touran Highline DSG TIL HURTIG LEVERING! 🚘

🔹DEEP BLACK PEARL

HIGHLIGHTS:
🔹Aftageligt Anhængertræk
🔹Adaptiv fartpilot
🔹Multifunktionslæderrat
🔹Parkeringssensorer, for og bag
🔹Multifunktionslæderrat med DSG skiftefunktion og varme
🔹Forsæder med højdeindstilling og varme
🔹Top comfortsæder, forsæder
🔹App-Connect inkl. Wireless Apple Carplay og Android Auto

🚘 Hos Semler Mobility Risskov tilbyder vi altid følgende:

🔵 FINANSIERING:
Vi tilbyder altid attraktive finansieringsløsninger både med og uden udbetaling. Kontakt os for tilbud tilpasset din økonomi.

🔵 BYTTEBIL: Vi tager alle biler i bytte uanset mærke, stand og km.,
, kørecomputer, stofindtræk, multifunktionsrat, læderrat, sportssæder, højdejust. forsæder, 7 personers, 16" alufælge, el-sidespejle, tågelygter, mørktonede ruder i bag, aftageligt træk, automatgear, varme i rat, motorkabinevarmer, fjernb. centrallås, nøglefri adgang, nøglefri tænding, udv. temp. måler, 4x el-ruder, elektrisk parkeringsbremse, 2 zone klima, adaptiv fartpilot, dab radio, dab+ radio, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, usb-c tilslutning, alarm, regnsensor, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, isofix, automatisk lys, airbag, vognbaneassistent', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/9d494763-3095-4a73-9174-6b858d0c0dcd.jpeg?class=S400X400', 'Risskov', 'Østjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6915614', '2026-11-21', 134900, 235000, 'KAN KØBES UDEN UDBETALING
Fremvisning efter aftale
Kontakt os i dag og book en tid, der passer dig.

Attraktiv finansiering

Fra 4,95 % rente ved 20 % udbetaling
Mulighed for 0 kr. i udbetaling

Billig i drift

Grøn ejerafgift: kr. 800 pr. halvår

✅ Inkluderet i prisen

Nummerplader
Leveringsomkostninger
6 måneders 100 % garanti på motor og drivlinie
Leveres nysynet og nyserviceret

Highlights

✅ Digital Cockpit
✅ Adaptiv fartpilot
✅ 3 Zone Klima
✅ Lane Assistent
✅ Led forlygter
✅ Apple Carplay



Kørecomputer, digitalt cockpit, bagagerumsdækken, multifunktionsrat, læderrat, stofindtræk, el indst. forsæder, justerbar lændestøtte, 16" alufælge, el-sidespejle m/varme, tågelygter, led kørelys, fuld led forlygter, kurvelys, led baglygter, tagræling, mørktonede ruder i bag, aftageligt træk, automatgear, ratgearskifte, fuldaut. klima, 3 zone klima, køl i handskerum, fjernb. centrallås, nøglefri tænding, fartpilot, adaptiv fartpilot, aut. nedbl. bakspejl, udv. temp. måler, sædevarme, 4x el-ruder, automatisk start/stop, dab radio, navigation, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, usb-a tilslutning, aux tilslutning, bakkamera, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, træthedsregistrering, skiltegenkendelse, isofix, lygtevasker, automatisk lys, fjernlysassistent, 6 airbags, antispin, esp, vognbaneassistent, automatisk nødbremsesystem, auto hold.

✔ Finansiering med eller uden udbetaling
✔ Lån via Accept Auto eller Resurs Bank
✔ Mulighed for udvidet garanti op til 48 måneder
✔ Hurtig levering – også i weekender (vi udleverer nummerplader)

Vi tager din bil i bytte
Hos Odense Bilsalg giver vi gerne et bud på din nuværende bil.

📞 Ring for fremvisning eller prøvekørsel: 24 44 35 36
📧 Mail: info@odense-bilsalg.dk

📍 BEMÆRK – NY ADRESSE
Vi er flyttet til ny lokation:
Ørnfeltvej 8, 5230 Odense M
Vi glæder os til at byde dig velkommen i vores nye omgivelser!', 'Forhandler', NULL, 'Odense M', 'Fyn');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7001242', '2026-11-21', 49800, 220000, '✅✅✅✅✅✅
◼️ 12/24/36/48 MDR UDVIDET GARANTI TILBYDES
◼️ BILEN LEVERES NYSYNET
◼️ BILEN LEVERES NYSERVICERET
◼️ PROFESSIONELT KLARGJORT

🤝 Vi tilbyder fleksibel finansiering gennem bl.a. Santander, Accept Auto og AL Finans!

🚗 VW UP! 1,0 75 HIGH UP! BMT 5D – 220.000 KM
📅 Årgang: 2013
⛽ OPGIVET TIL 23,8 KM/L

🚗 HIGHLIGHTS AF UDSTYR:
⭐️ 16" ALUFÆLGE
⭐️ EL-SOLTAG
⭐️ SÆDEVARME
⭐️ AIRCONDITION
⭐️ APPLE CARPLAY & ANDROID AUTO
⭐️ AUTOMATISK NØDBREMSESYSTEM

Bagagerumsdækken, dobbelt bagagerumsbund, læderrat, stofindtræk, højdejust. førersæde, splitbagsæde, alufælge, 16" alufælge, el-sidespejle m/varme, tågelygter, fjernb. centrallås, sædevarme, el-ruder, automatisk start/stop, aircondition, fast hastighed, dab radio, musikstreaming via bluetooth, android auto, apple carplay, isofix, airbag, esp, automatisk nødbremsesystem, el-soltag.

📍 AUTOONE ROSKILDE
Københavnsvej 103
4000 Roskilde

🕒 ÅBNINGSTIDER
Mandag – fredag: 10:00 – 17:00
Lørdag: Lukket
Søndag: 12:00 – 16:00

📞 Kontakt os gerne på +45 22 11 44 44, for yderligere information, finansiering eller en prøvetur.

AUTOONE – VI GLÆDER OS TIL AT BYDE DIG VELKOMMEN!', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/32dc4422-0387-45fc-83ae-1a6657209cac.jpeg?class=S400X400', 'Roskilde', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7023800', '2026-11-21', 79990, 80000, 'Pæn og velholdt VW UP! sælges. 
Velkørende bil med lave omkostninger, klar til at køre mange flere kilometer.

Sælges for kunde!

Highlights
🟢 Multifunktionsrat
🟢 Fuldautomatisk klimaanlæg
🟢 Sædevarme foran
🟢 Bluetooth til håndfri telefoni og musik
🟢 El-ruder og el-sidespejle
🟢 Fjernbetjent centrallås
🟢 Automatisk lys med LED-kørelys
🟢 Automatisk regnsensor

Finansiering & Garanti
🛡️ Tryghed med CarGarantie / Fragus: Ekstra brugtbilsgaranti kan tilkøbes fra 12-48 måneder! Alle vores biler kan leveres nysynet og nyserviceret inkl. 3 måneders garanti til prisen.
💳 Finansiering via Santander: Vi laver gerne et finansieringsforslag med eller uden udbetaling – kontakt os for at få et tilbud, der passer dig.

𝐑𝐈𝐍𝐆 𝐀𝐋𝐓𝐈𝐃 𝐈 𝐅𝐎𝐑𝐕𝐄𝐉𝐄𝐍 𝐅Ø𝐑 𝐈 𝐊𝐎𝐌𝐌𝐄𝐑, 𝐒Å 𝐁Å𝐃𝐄 𝐕𝐈 𝐎𝐆 𝐁𝐈𝐋𝐄𝐍 𝐄𝐑 𝐊𝐋𝐀𝐑 𝐓𝐈𝐋 𝐉𝐄𝐑!

Se vores biler på www.workshop-bilsalg.dk

🔄 OBS: Vi tager gerne din gamle bil i bytte!
💳 Vi hjælper gerne med finansiering

Der tages forbehold for tastefejl.

🟢▸𝐅𝐨𝐫 𝐦𝐞𝐫𝐞 𝐢𝐧𝐟𝐨𝐫𝐦𝐚𝐭𝐢𝐨𝐧 𝐞𝐥𝐥𝐞𝐫 𝐟𝐨𝐫 𝐚𝐭 𝐚𝐫𝐫𝐚𝐧𝐠𝐞𝐫𝐞 𝐞𝐧 𝐩𝐫ø𝐯𝐞𝐤ø𝐫𝐬𝐞𝐥, 𝐤𝐨𝐧𝐭𝐚𝐤𝐭 𝐨𝐬 𝐡𝐞𝐫:

𝐖𝐨𝐫𝐤𝐬𝐡𝐨𝐩 𝐁𝐢𝐥𝐬𝐚𝐥𝐠:
📍 Industrivej 21, 6392 Bolderslev
📧 kt.workshopaps@gmail.com
📞 21 90 00 92

𝐕𝐢 𝐬𝐞𝐬 𝐡𝐨𝐬 𝐖𝐨𝐫𝐤𝐬𝐡𝐨𝐩 𝐁𝐢𝐥𝐡𝐮𝐬! ⭐

kørecomputer, bagagerumsdækken, dobbelt bagagerumsbund, multifunktionsrat, læderrat, højdejust. førersæde, splitbagsæde, el-klapbare sidespejle m/varme, led kørelys, centrallås, fjernb. centrallås, udv. temp. måler, sædevarme, el-ruder, automatisk start/stop, fuldaut. klima, dab radio, håndfrit til mobil, musikstreaming via bluetooth, sd kortlæser, aux tilslutning, alarm, regnsensor, dæktryksmåler, isofix, automatisk lys, airbag, antispin, esp.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/33a05555-e459-42b5-b721-7f60ac764452.jpeg?class=S400X400', 'Bolderslev', 'Syd- og Sønderjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7033696', '2026-11-21', 174780, 78000, '👍Style Udstyr
👍DSG 7
👍LED forlygter
👍Aftageligt træk
👍El-klapbare sidespejle m/varme
👍2 zone klima
👍Bakkamera
👍Parkeringssensor For & Bag
👍Vognbaneassistent
👍Apple CarPlay & Android Auto
👍Adaptiv Fartpilot
👍Digitalt Cockpit

kørecomputer, læderrat, multifunktionsrat, digitalt cockpit, højdejust. førersæde, stofindtræk, alufælge, el-sidespejle, el-klapbare sidespejle m/varme, fuld led forlygter, led baglygter, mørktonede ruder i bag, tagræling, tågelygter, led kørelys, automatgear, aftageligt træk, ratgearskifte, fjernb. centrallås, udv. temp. måler, 4x el-ruder, el-ruder, sædevarme, nøglefri tænding, trådløs mobilopladning, 2 zone klima, adaptiv fartpilot, dab radio, håndfrit til mobil, apple carplay, android auto, musikstreaming via bluetooth, dab+ radio, usb-c tilslutning, alarm, regnsensor, bakkamera, parkeringssensor (for), parkeringssensor (bag), dæktryksmåler, automatisk lys, airbag, automatisk nødbremsesystem, vognbaneassistent, esp, isofix

Bilens pris er inkl. leveringsomkostninger ekskl. nummerpladegebyr 1.580, - 🚦Undervognsbehandling kr. 5.600, - 🚦Finansiering med og uden udbetaling. 🚦Du kan fremover blive kunde på vores værksted med dertil hørende fordele

, fjernlysassistent', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/d4a2655c-387d-4389-bac2-23617e048cfe.jpg?class=S400X400', 'Hillerød', 'Nordsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7061231', '2026-11-21', 119900, 153000, '🔵𝗞𝗔𝗡 𝗙𝗜𝗡𝗔𝗡𝗦𝗜𝗘𝗥𝗘𝗦 𝗙𝗥𝗔 1968 𝗞𝗥/𝗠𝗗𝗥 𝗨𝗗𝗘𝗡 𝗨𝗗𝗕𝗘𝗧𝗔𝗟𝗜𝗡𝗚🔵
___________________________________

🔹Mærke: VW 
🔹Model: Golf VII Comfortline DSG 5d
🔹Model Årgang: 2019
🔹Motor: 1,5 TSi Benzin 150HK
🔹Km: 153.000
🔹Forbrug: 21,5 km/l
🔹Vægtafgift: KUN 800 kr halvårligt
___________________________________

𝗛𝗜𝗚𝗛𝗟𝗜𝗚𝗛𝗧𝗦
🔵DSG AUTOMATGEAR
🔵RATGEARSKIFTE
🔵16” VW ALUFÆLGE
🔵PARKPILOT
🔵PARKERINGSSENSOR FOR/BAG
🔵ELEKTRISK PARKERINGSBREMSE
🔵EL-KLAPBARE SIDESPEJLE M. VARME
🔵NAVIGATION VIA CARPLAY®
🔵ADAPTIV FARTPILOT
🔵LIGHTASSIST
🔵LED KØRELYS
🔵LED BAGLYGTER
🔵APPLE CARPLAY®
🔵ANDROID AUTO®
🔵MULTIFUNKTIONSRAT
🔵TÅGELYGTER
🔵REGNSENSOR
🔵AUTO START/STOP
🔵AUTO HOLD
🔵FULD AUT. KLIMA
🔵AIRCONDITION
🔵LYGTEVASKER
🔵SÆDEVARME
🔵LÆDERRAT
🔵ALARM
🔵ISOFIX
🔵AUX/USB
🔵12 VOLT STICK



𝗜𝗡𝗙𝗢:🧾
✅𝗦𝗘𝗥𝗩𝗜𝗖𝗘𝗕𝗢𝗚 📁
✅𝗡𝗬𝗦𝗘𝗥𝗩𝗜𝗖𝗘𝗥𝗘𝗧
✅𝗡𝗬𝗦𝗬𝗡𝗘𝗧 11/26
✅Ø𝗞𝗢𝗡𝗢𝗠𝗜𝗦𝗞
✅𝗟𝗔𝗩 𝗞𝗠

___________________________________

𝗨𝗗𝗦𝗧𝗬𝗥:
kørecomputer, bagagerumsdækken, multifunktionsrat, læderrat, stofindtræk, højdejust. førersæde, justerbar lændestøtte, splitbagsæde, 16" alufælge, el-klapbare sidespejle m/varme, tågelygter, led kørelys, led baglygter, automatgear, ratgearskifte, køl i handskerum, fjernb. centrallås, udv. temp. måler, sædevarme, 4x el-ruder, automatisk start/stop, elektrisk parkeringsbremse, app integration, fuldaut. klima, adaptiv fartpilot, cd/radio, navigation, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, sd kortlæser, usb-a tilslutning, aux tilslutning, alarm, regnsensor, parkeringssensor (bag), parkeringssensor (for), træthedsregistrering, isofix, lygtevasker, automatisk lys, airbag, db. airbags, antispin, esp, stemmebetjening, auto hold

Rigtig flot & velholdt økonomisk Golf VII 1,5 TSi 150 COMFORTLINE DSG 5d fra VW som køre 21 ,5 km/l og KUN 800kr i halvårligt vægtafgift med de kraftfulde 150HK❗️

🔘119.900, -ᴰᴷᴷ
___________________________________

✔️𝘼𝙏𝙏𝙍𝘼𝙆𝙏𝙄𝙑 𝙁𝙄𝙉𝘼𝙉𝙎𝙄𝙀𝙍𝙄𝙉𝙂 𝙏𝙄𝙇𝘽𝙔𝘿𝙀𝙎 𝙐𝘿𝙀𝙉 𝙐𝘿𝘽𝙀𝙏𝘼𝙇𝙄𝙉𝙂✔️

🔵𝗞𝗔𝗡 𝗙𝗜𝗡𝗔𝗡𝗦𝗜𝗘𝗥𝗘𝗦 𝗙𝗥𝗔 1968 𝗞𝗥/𝗠𝗗𝗥 𝗨𝗗𝗘𝗡 𝗨𝗗𝗕𝗘𝗧𝗔𝗟𝗜𝗡𝗚

🔵𝗕𝗜𝗟𝗟𝗜𝗚 𝗙𝗢𝗥𝗦𝗜𝗞𝗥𝗜𝗡𝗚 𝗧𝗜𝗟𝗕𝗬𝗗𝗘𝗦 𝗜 𝗙𝗢𝗥𝗕𝗜𝗡𝗗𝗘𝗟𝗦𝗘 𝗠𝗘𝗗 𝗗𝗜𝗧 𝗕𝗜𝗟𝗞Ø𝗕

🔵𝗔𝗟𝗟𝗘 𝗩𝗢𝗥𝗘𝗦 𝗕𝗜𝗟𝗘𝗥 𝗞𝗔𝗡 𝗟𝗘𝗩𝗘𝗥𝗘𝗦 𝗠𝗘𝗗 𝗧𝗥Æ𝗞 𝗙𝗢𝗥 𝗘𝗡 𝗠𝗘𝗥𝗣𝗥𝗜𝗦 𝗙𝗥𝗔 3999, -

🔵𝗔𝗟𝗟𝗘 𝗩𝗢𝗥𝗘𝗦 𝗕𝗜𝗟𝗘𝗥 𝗞𝗔𝗡 𝗟𝗘𝗩𝗘𝗥𝗘𝗦 𝗡𝗬𝗦𝗬𝗡𝗘𝗧 𝗙𝗢𝗥 𝗘𝗡 𝗠𝗘𝗥𝗣𝗥𝗜𝗦 𝗣Å 1890, -

🔵𝗩𝗜 𝗞𝗔𝗡 𝗧𝗜𝗟𝗕𝗬𝗗𝗘 𝗘𝗡 𝗚𝗔𝗥𝗔𝗡𝗧𝗜𝗙𝗢𝗥𝗦𝗜𝗞𝗥𝗜𝗡𝗚 𝗜 𝗢𝗣 𝗧𝗜𝗟 𝟮𝟰 𝗠Å𝗡𝗘𝗗𝗘𝗥!

🔵𝗩𝗜 𝗘𝗥 𝗠𝗘𝗗𝗟𝗘𝗠 𝗔𝗙 𝗔𝗨𝗧𝗢𝗕𝗥𝗔𝗡𝗖𝗛𝗘𝗡 𝗗𝗔𝗡𝗠𝗔𝗥𝗞, 𝘀𝗼𝗺 𝘀𝗶𝗸𝗿𝗲𝗿 𝗳𝗼𝗿𝗯𝗿𝘂𝗴𝗲𝗿𝗻𝗲 𝗲𝗻 𝗧𝗿𝘆𝗴 & 𝗦𝗶𝗸𝗸𝗲𝗿 𝗛𝗮𝗻𝗱𝗲𝗹!

🔵𝗩𝗜 𝗘𝗥 𝗡𝗨𝗠𝗠𝗘𝗥𝗣𝗟𝗔𝗗𝗘𝗢𝗣𝗘𝗥𝗔𝗧Ø𝗥 𝗢𝗚 𝗛𝗔𝗥 𝗗𝗘𝗥𝗙𝗢𝗥 𝗔𝗟𝗧𝗜𝗗 𝗡𝗨𝗠𝗠𝗘𝗥𝗣𝗟𝗔𝗗𝗘𝗥 𝗞𝗟𝗔𝗥 𝗧𝗜𝗟 𝗗𝗜𝗡 𝗡𝗬𝗘 𝗕𝗜𝗟

🔵𝗩𝗜 𝗧𝗔𝗚𝗘𝗥 𝗚𝗘𝗥𝗡𝗘 𝗗𝗜𝗡 𝗚𝗔𝗠𝗟𝗘 𝗕𝗜𝗟 𝗜 𝗕𝗬𝗧𝗧𝗘
___________________________________

SE FLERE BILER PÅ VORES
HJEMMESIDE: WWW.ELETERBILER.DK

KONTAKT OS, OG VI VILLE HJÆLPE DIG MED EN TRYG OG SIKKER HANDEL 🤝
___________________________________

𝗘𝗟𝗘𝗧𝗘𝗥 𝗕𝗜𝗟𝗘𝗥 𝗔𝗽𝗦

📍Brovadvej 23
7000 Fredericia📍

Man. - Fre: 10.00 - 17.00
Lør. - Søn: 11.00 - 16.00

☎️ +𝟰𝟱 𝟱𝟮 𝟳𝟬 𝟳𝟬 𝟬𝟰
☎️ +𝟰𝟱 𝟮𝟮 𝟳𝟰 𝟳𝟵 𝟵𝟵

*Der tages forbehold for indtastningsfejl 📠', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/583b012f-484c-4c28-aaa8-ead6f2187f63.jpeg?class=S400X400', 'Fredericia', 'Syd- og Sønderjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6906596', '2026-11-21', 89900, 104000, '𝐕𝐢 𝐭𝐚𝐠𝐞𝐫 𝐠𝐞𝐫𝐧𝐞 𝐝𝐢𝐧 𝐛𝐫𝐮𝐠𝐭𝐞 𝐛𝐢𝐥 𝐢 𝐛𝐲𝐭𝐭𝐞, 𝐮𝐚𝐧𝐬𝐞𝐭 𝐬𝐭𝐚𝐧𝐝, 𝐚̊𝐫𝐠𝐚𝐧𝐠 𝐨𝐠 𝐤𝐢𝐥𝐨𝐦𝐞𝐭𝐞𝐫

Oplev den populære og velkørende VW Polo 1,2 TSi 90 Comfortline BMT - en komfortabel og økonomisk hatchback med den stærke og driftssikre TSi-motor. Her får du tysk kvalitet, høj komfort og en bil, der er perfekt både til bykørsel og længere ture. Bilen leveres gennemgået på værksted for fejl og mangler inden levering samt frisk nysynet

Kører op til hele 21,7 km/l og holder økonomien nede med lav ejerafgift.

𝐊ø𝐛 𝐦𝐞𝐝 𝐭𝐫𝐲𝐠𝐡𝐞𝐝
3 måneders motor- og gearkassegaranti, nysynet og 24 måneders reklamationsret

𝐇𝐨𝐬 𝐓𝐫𝐮𝐬𝐭 𝐁𝐢𝐥𝐞𝐫 𝐠𝐚𝐫𝐚𝐧𝐭𝐞𝐫𝐞 𝐯𝐢 𝐚𝐥𝐭𝐢𝐝:
✅ 3 måneders motor & gearkasse garanti
✅ Nysynet indenfor seneste 3 måneder
✅ Kvalitetssikrede køretøjer
✅ 24 måneders reklamationsret
✅ Landets billigste bilforsikring

𝐔𝐝𝐬𝐭𝐲𝐫𝐞𝐭 𝐦𝐞𝐝:
Aircondition, fartpilot, Bluetooth, touchskærm, City Emergency Brake, multifunktionsrat, sædevarme, læderrat, fjernb. centrallås, el-ruder, el-spejle m/varme, højdejust. førersæde, USB & AUX tilslutning, infotainment system, træthedsregistrering, city steering, isofix, kopholder, splitbagsæde, ESP, ABS, antispin, airbag, servo, start/stop system, komfortblink m.m.

𝐓𝐑Æ𝐊 𝐊𝐀𝐍 𝐏Å𝐌𝐎𝐍𝐓𝐄𝐑𝐄𝐒:
Kan trække op til 1.000 kg.

𝐅𝐢𝐧𝐚𝐧𝐜𝐢𝐞𝐫𝐢𝐧𝐠 𝐨𝐠 𝐟𝐨𝐫𝐬𝐢𝐤𝐫𝐢𝐧𝐠:
Finansiering fra kun 1195,-/mdr. uden udbetaling.
Få fuld kasko fra kun 349 kr./mdr.

𝐔𝐝𝐯𝐢𝐝𝐞𝐭 𝐆𝐚𝐫𝐚𝐧𝐭𝐢
Vi tilbyder udvidet mekanisk garanti fra 170 kr./mdr.

𝐔𝐧𝐝𝐠𝐚̊ 𝐚𝐭 𝐤ø𝐫𝐞 𝐟𝐨𝐫𝐠æ𝐯𝐞𝐬
Ring venligst inden for at sikre, at bilen er på lager, og vi er til stede.

𝐓ø𝐯 𝐢𝐤𝐤𝐞 – 𝐤𝐨𝐧𝐭𝐚𝐤𝐭 𝐨𝐬 𝐢 𝐝𝐚𝐠 𝐟𝐨𝐫 𝐚𝐭 𝐛𝐨𝐨𝐤𝐞 𝐞𝐧 𝐩𝐫ø𝐯𝐞𝐭𝐮𝐫!

Vi tager forbehold for tastefejl og prisændringer', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/22a081fb-d424-46d7-96a4-66989d9f65a5.jpeg?class=S400X400', 'Herning', 'Vestjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7005311', '2026-11-21', 132900, 146000, 'FIN OG VELKØRENDE VW POLO FRA  2021 I SØLVMETAL, DSG AUTOMATGEAR, GIVER BÅDE KOMFORT OG KØREGLÆDE.
DET ER HIGHLINE MODELLEN, SÅ DEN ER RIGTIG GODT UDSTYRET MED FX.....

- DIGITAL COCKPIT
- TRÅDLØS APPLE CARPLAY & ANDROID (NAVIGATION)
- ADAPTIV FARTPILOT
- IQ DRIVE
- NØGLEFRI BETJENING
- BAKKAMERA, SAMT P SENSOR FOR & BAG

- kørecomputer, digitalt cockpit, bagagerumsdækken, 
- stofindtræk, læderrat, multifunktionsrat, 
- højdejust. førersæde, højdejust. forsæder, splitbagsæde, 
- alufælge, el-sidespejle m/varme, tågelygter, led kørelys, 
- kurvelys, automatgear, fjernb. centrallås, nøglefri tænding, 
- nøglefri adgang, sædevarme, 4x el-ruder, 
- automatisk start/stop, 2 zone klima, adaptiv fartpilot, 
- dab radio, håndfrit til mobil, apple carplay, android auto, 
- musikstreaming via bluetooth, usb-a tilslutning, 
- regnsensor, bakkamera, parkeringssensor (bag), 
- parkeringssensor (for), dæktryksmåler, 
- træthedsregistrering, isofix, airbag, esp, 
- automatisk nødbremsesystem

Prisen er ex. nummerplader', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/ec242c1d-e236-4dff-bba8-a809ac2f39bd.jpg?class=S400X400', 'Rask Mølle', 'Østjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6996294', '2026-11-21', 149900, 166000, 'Formidlingssalg

✅ - 7-pers
✅ - Automatgear
✅ - AppleCarPlay / AndroidAuto
✅ - Massage i førersæde
✅ - Alcantaraindtræk
✅ - El-klapbare sidespejle med varme
✅ - 3 zone klima
✅ - Parkeringssensor for + bag
✅ - El-betjent bagklap
✅ - El-betjent bagklap
✅ - Adaptiv fartpilot
✅ - Nøglefri adgang
✅ - Nøglefri tænding
✅ - Elektrisk parkeringsbremse
✅ - Autohold
✅ - Sædevarme
✅ - Mørktonede ruder bag
✅ - Aftageligt træk


kørecomputer, multifunktionsrat, højdejust. forsæder, el-justerbar lændestøtte, højdejust. førersæde, læderrat, alcantaraindtræk, splitbagsæde, 17" alufælge, helårshjul, el-klapbare sidespejle m/varme, tågelygter, tagræling, mørktonede ruder i bag, aftageligt træk, automatgear, nøglefri adgang, nøglefri tænding, fjernb. centrallås, automatisk start/stop, elektrisk parkeringsbremse, ratgearskifte, sædevarme, el betjent bagklap, 4x el-ruder, app integration, 3 zone klima, adaptiv fartpilot, musikstreaming via bluetooth, android auto, apple carplay, dab radio, aux tilslutning, usb-a tilslutning, isofix, 7 airbags, auto hold, regnsensor, parkeringssensor (bag), parkeringssensor (for), esp, automatisk nødbremsesystem, dæktryksmåler, automatisk lys

🚘 Vi tager din bil i bytte!	
	
Hesselager Biler	
Formervangen 8, 2600 Glostrup
📞  50 22 44 33	
	
⏱️ Åbningstider:	
Mandag - fredag: 10:00 - 17:00	
Lørdag & søndag: 11:00 - 16:00	
	
Vi tager forbehold for tastefejl.', 'Forhandler', NULL, 'Glostrup', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6828925', '2026-11-21', 74900, 135000, 'SE FLERE BILER PÅ WWW.LUNDBILER.DK..FIN OG VELHOLDT VW GOLF VII, ALLE SERVICE OVERHOLDT, TIDL. PAVA BEHANDLET, UDSTYR SÅSOM KLIMAANLÆG, FARTPILOT, P-SENSOR BAG, REGNSENSOR, AUT. NEDBL. BAKSPEJL OG MEGET MEGET MERE.....RING 20 10 23 00 FOR BESIGTIGELSE SÅ SØRGER VI FOR AT BILEN HOLDER KLAR NÅR DU KOMMER...., kørecomputer, splitbagsæde, bagagerumsdækken, stofindtræk, højdejust. førersæde, alufælge, el-sidespejle m/varme, tågelygter, centrallås, udv. temp. måler, 4x el-ruder, fuldaut. klima, fjernb. centrallås, fartpilot, 2 zone klima, aut. nedbl. bakspejl, sædevarme, airbag, regnsensor, parkeringssensor (bag), automatisk lys, isofix, esp', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/ddb38d6a-b42f-4f30-8600-faaa91b2ac5a.jpeg?class=S400X400', 'Bagsværd', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7023743', '2026-11-21', 119700, 186000, 'BEMÆRK:

- HIGHLINE MODEL
- PARKERINGS SENSOR FOR/BAG
- BAKKAMERA
- ADAPTIVE FARTPILOT
- CLIMATRONIC
- SÆDEVARME
- 4 x EL RUDER
- EL KLAPBARE SIDESPEJLE MED VARME
- APPLE CARPLAY + ANDROID AUTO
- BLUETOTTH + USB
- PÆN OG VELHOLDT BIL
- LEVERES NYSYNET

Oplysninger fra DMR: Tågelygter, Lys og syn pakke, Kørecomputer Plus, Climatronic, Midterarmlæn, foran, Multifunktionslæderrat, 17" Letmetalfælge, Fartpilot, adaptiv, Tonede ruder, bag, 9WT App-Connect, X3 Indium grå metallic, W30 DK pakke, automatgear.

BILLIG FORSIKRING TILBYDES, OGSÅ TIL 1.GANGS KØBERE -
FINANSIERING FORMIDLES, RING OG HØRE NÆRMERE.
VI TAGER GERNE DIN BIL I BYTTE.

ALLE VORES BILER HAR VÆRET IGENNEM VORES KLARGØRING OG ALLE PRISER ER INKL. KLARGØRINGS OMKOSTNINGER.

*FORBEHOLD FOR TASTEFEJL*', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/ee238385-017a-4b95-80a7-5867d25cd218.jpeg?class=S400X400', 'Glostrup', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6986099', '2026-11-21', 99900, 140000, 'Highlights:
✅ DSG Automatgear
✅ Adaptiv Fartpilot
✅ AUX
✅ Varme i rattet & sæderne
✅ 2-zonet klimaanlæg
✅ Parkeringssensor
✅ Automatisk lyssensor
✅ Pæn og velholdt
✅ Leveres Nysynet og Serviceret.

kørecomputer, stofindtræk, læderrat, højdejust. forsæder, splitbagsæde, alufælge, el-sidespejle m/varme, tågelygter, træk, automatgear, varme i rat, aircondition, 2 zone fuldaut. klima, køl i handskerum, fjernb. centrallås, adaptiv fartpilot, udv. temp. måler, aut. nedbl. bakspejl, 4x el-ruder, elektrisk parkeringsbremse, cd/radio, håndfrit til mobil, aux tilslutning, parkeringssensor, dæktryksmåler, isofix, automatisk lys, airbag, esp.

Ring og få et uforpligtende finansierings eller leasing tilbud.
Vi tager naturligvis gerne din gamle bil i bytte.

UNGDÅ AT KØRE FORGÆVES, FOR FREMVISNING AF BIL, SKAL DER RINGES I FORVEJEN.

Vi tager forbehold for evt. taste & beregningsfejl.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/bddf9de3-f531-48a8-81ed-5da3226d1880.jpeg?class=S400X400', 'Farum', 'Nordsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7061220', '2026-11-21', 66895, 64500, '🚗𝐕𝐨𝐥𝐤𝐬𝐰𝐚𝐠𝐞𝐧 𝐔𝐩! 𝟏,𝟎 𝐌𝐏𝐢 𝟔𝟎 𝐌𝐨𝐯𝐞 𝐁𝐌𝐓 𝟓𝐝

✅ Ring til os på 2239 6085 eller skriv til os på ✉️ ld@brdr-danbiler.dk
– vi hjælper dig gerne! Hverdage 9:00 - 18:00 | Søndag 11:00 - 15:00

✅ Bemærk bilen står i vores afdeling på Vølundsvej 2
✅ 3400 Hillerød

🚗 Book en prøvetur i dag – denne bil skal opleves!
🚙 Én ejer | Ikke-ryger | Meget pæn og velholdt
📍 𝐒𝐭å𝐫 𝐤𝐥𝐚𝐫 𝐭𝐢𝐥 𝐨𝐦𝐠å𝐞𝐧𝐝𝐞 𝐥𝐞𝐯𝐞𝐫𝐢𝐧𝐠

✅𝐁𝐄𝐌Æ𝐑𝐊! 𝐁𝐢𝐥𝐞𝐧 𝐛𝐥𝐢𝐯𝐞𝐫 𝐥𝐞𝐯𝐞𝐫𝐞𝐭 𝐍𝐲𝐬𝐲𝐧𝐞𝐭.& 𝐧𝐞𝐭𝐨𝐩 𝐍𝐲𝐬𝐞𝐫𝐯𝐢𝐜𝐞𝐫𝐞𝐭

✅ Highlights
✅ Bemærk km kun 64.500-
✅ Alt i sikkerhed
✅ Fuldautomatisk klimaanlæg
✅ 3-eget multifunktionslæderrat
✅ Håndfri mobiltelefon via Bluetooth
✅ Automatisk lys med Coming/Leaving Home
✅ Mobilholder med VW App-betjening
✅ Navigation via smartphone-integration
✅ Radio med DAB/DAB+
✅ Regn- og lyssensor
✅ Højdejusterbare forsæder
✅ Mørktonede ruder bag
✅ Elektrisk indstillelige og elopvarmede sidespejle
✅ Sædevarme foran
✅ Variabel bagagerumsbund
✅ Meget pæn og velholdt bil
✅ Farve: Teal blå


✅UDSTYR!
3-Eget Multifunktions, Læderrat, Håndfrit til Mobil, Bluetooth, Smartphoneintegration med USB, Radio "Composition Phone", W19 DK pakke,  LED-Kørelys, Tågeforlygter m. kurvelys, City Emergency Brake,Mobilholder m. Fjernbetjent centrallås, startspærre, infocenter, kørecomputer, udv. temp. måler, Regnsensor, sædevarme, Højdejust. forsæder, el-ruder, Sidespejle, el-indstillelige og -opvarmelige, splitbagsæde, kopholder, bagagerumsdækken, isofix, usb tilslutning, dæktryksmåler, automatisk lys, led kørelys, 6 airbags, abs, esp, servo, automatisk nødbremsesystem, Én ejer | Ikke-ryger | Meget pæn og velholdt

✅ Ring til os på 2239 6085 eller skriv til os på ✉️ ld@brdr-danbiler.dk
– vi hjælper dig gerne!

*Forbehold for indtastnings og beregnings fejl.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/6d07facc-70a1-41be-88f9-8ed12f20295e.jpeg?class=S400X400', 'Hillerød', 'Nordsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7015491', '2026-11-21', 164495, 112000, 'Virkelig flot & velholdt familiebil!

✅ Vi tilbyder altid op til 2 års tryghedspakke med uvildig fejlfri brugtbilstest
✅ Bilen er nysynet den. 25.09.2026 ved 112.000 km.
✅ Bilen har en flot servicehistorik fra autoriseret VW værksted & seneste er fortaget den. 03.09.2026 ved 111.000 km.
✅ Automatgear DSG-7 med paddelshift (ratgearskifte)
✅ Digitalt cockpit
✅ Bakkamera med parkeringssensor både for & bag
✅ Apple carplay/Android auto
✅ Navigation
✅ Aftageligt anhængertræk - 1.600 kg.
✅ Adaptiv fartpilot
✅ Fjernlysassistent (Automatisk op & ned blænding)
✅ 3 zone klima med aircondition & køl i handskerum
✅ Vognbaneassistent
✅ 18" originale VW alufælge med gode Michelin sommerdæk
✅ Keyless (nøglefri)
✅ Mørktonede ruder i bag

UDSTYRSLISTE:
Træthedsregistrering, Fartpilot, Light assist, PreCrash , Måtter, DAB+, Climatronic, Bakkamera, Radio "Composition Media", Forsæder med indstillelig varme, Tågeforlygter m. drejelys, Siderudelister, blanke, Multifunktionslæderrat, Regnsensor, Front assist m. City Emergency Brake, Forsæder komfort, Fartpilot, adaptiv, App Connect, Tonede ruder bag, Lane assist, Instrumenter digitale. Active Info Display, Parkeringssensorer for og bag, K2 Pyrite sølv metallic, kørecomputer, digitalt cockpit, bagagerumsdækken, dobbelt bagagerumsbund, multifunktionsrat, læderrat, stofindtræk, højdejust. førersæde, højdejust. forsæder, el komfortsæder, el indst. førersæde, el-justerbar lændestøtte, justerbar lændestøtte, splitbagsæde, 18" alufælge, el-sidespejle m/varme, tågelygter, tagræling, mørktonede ruder i bag, automatgear, ratgearskifte, køl i handskerum, centrallås, fjernb. centrallås, nøglefri adgang, nøglefri tænding, aut. nedbl. bakspejl, udv. temp. måler, sædevarme, 4x el-ruder, automatisk start/stop, elektrisk parkeringsbremse, adaptiv fartpilot, dab radio, navigation, håndfrit til mobil, musikstreaming via bluetooth, apple carplay, android auto, bagsæde underholdningssystem, usb-a tilslutning, regnsensor, bakkamera, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, træthedsregistrering, isofix, automatisk lys, fjernlysassistent, 6 airbags, antispin, esp, vognbaneassistent, auto hold, automatisk nødassistent, automatisk nødbremsesystem, 3 zone klima, aftageligt træk

TILKØB:
Komplet undervognsbehandling fra 4.600, -

DIN SIKKERHED:
Reklamationsret jf. købeloven med mulighed for uvildig brugtbilstest samt udvidet garanti forsikringer. Vi stiller kilometer garanti og handler ikke med tidligere skadede/genopbyggede biler

FINANSERING:
Få altid en skræddersyet finansiering som passer dig

FORSIKRING:
Få et uforpligtende forsikringstilbud via Topdanmark & få 20% i rabat det første år

BYTTEBILER:
Få altid en uforpligtende vurdering

SE MERE OM OS PÅ:
www.au2outlet.dk', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/ef9c3300-49b8-487a-804e-b3336e744a64.jpg?class=S400X400', 'Helsinge', 'Nordsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7005240', '2026-11-21', 249900, 56000, '1 EJERS, TIDLIGERE UNDERVOGNSBEHANDLET, DK PAKKE, DK KOMFORTPAKKE, DK LED PAKKE, NØGLEFRI BETJENING, TRAVEL ASSIST, DIGITAL COCKPIT, BAKKAMERA, PARKERINGS ASSISTENT, AMBIENTELYS, BLINDSPOT SENSER, APP CONNECT, 17" ALUFÆLGE , kørecomputer, dobbelt bagagerumsbund, multifunktionsrat, sportssæder, højdejust. forsæder, ambiente belysning, digitalt cockpit, læderrat, justerbar lændestøtte, stofindtræk, mørk loftbeklædning, 17" alufælge, kurvelys, dynamisk blinklys i bag, tågelygter, led kørelys, led baglygter, el-klapbare sidespejle m/varme, matrix led forlygter, mørktonede ruder i bag, automatgear, nøglefri adgang, automatisk start/stop, ratgearskifte, nøglefri tænding, aut. nedbl. bakspejl, sædevarme, fjernb. centrallås, udv. temp. måler, 4x el-ruder, app integration, 2 zone klima, adaptiv fartpilot med kø-assistent, dab+ radio, musikstreaming via bluetooth, android auto, dab radio, håndfrit til mobil, apple carplay, træthedsregistrering, isofix, fjernlysassistent, blindvinkelsassistent, regnsensor, parkeringssensor (bag), airbag, esp, vognbaneassistent, automatisk nødbremsesystem, automatisk parkeringssystem, bakkamera, parkeringssensor (for), dæktryksmåler, automatisk lys', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/4bbf5206-b901-4990-b80c-adaa369e5213.jpg?class=S400X400', 'Sakskøbing', 'Lolland-Falster');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6986025', '2026-11-21', 164900, 76000, 'Flot og veludstyret VW T-roc med Bakkamera, Beats Sound System m. subwoofer, Adaptiv fartpilot og meget meget mere.

Landsdækkende GO SAFE Premium garanti tilbydes til denne bil:
✅ 24 mdr. kr. 7.495,-
✅ 36 mdr. kr. 9.995,-

-Indium grey metallak
-Beats Sound System m. subwoofer
-Adaptiv fartpilot
-Lane assist
-16" alufælge m. vinterdæk
-2 zone klima
-Sædevarme foran
-Multifunktionsrat m. varme
-Bakkamera
-Parkeringssensor for og bag
-App Connect (Apple CarPlay & Android Auto)

Navigation kan benyttes igennem App Connect.

Multifunktionsrat, kørecomputer, multifunktionsrat, højdejust. forsæder, læderrat, bagagerumsdækken, stofindtræk, højdejust. førersæde, splitbagsæde, 16" alufælge, vinterhjul, el-sidespejle m/varme, tagræling, varme i rat, aircondition, adaptiv fartpilot, elektrisk parkeringsbremse, fuldaut. klima, fjernb. centrallås, fartpilot, aut. nedbl. bakspejl, sædevarme, el-ruder, 2 zone klima, udv. temp. måler, 4x el-ruder, dab+ radio, musikstreaming via bluetooth, navigation, android auto, håndfrit til mobil, apple carplay, isofix, auto hold, automatisk nødbremsesystem, vognbaneassistent, esp, regnsensor, bakkamera, parkeringssensor (for), parkeringssensor (bag), automatisk lys

🏦 Vi tilbyder finansiering med og uden udbetaling.

Kontakt os, så laver vi hurtigt en beregning. 🖥 carplace.dk - 📞 69 155 888

Den annonceret pris er inkl. leveringsomkostninger, ekskl. nummerpladegebyr kr. 1680,-', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/cf7e0154-a49c-4255-aefa-1c49e3f2726f.jpg?class=S400X400', 'Hillerød', 'Nordsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7015449', '2026-11-21', 269900, 138000, 'kørecomputer, digitalt cockpit, dobbelt bagagerumsbund, multifunktionsrat, læderrat, kunstlæderindtræk, højdejust. førersæde, el indst. førersæde, el indst. forsæder, højdejust. forsæder, el indst. førersæde m. memory, el-justerbar lændestøtte, el komfortsæder, ambiente belysning, 20" alufælge, el-soltag, glastag, el-klapbare sidespejle m/varme, tågelygter, led kørelys, kurvelys, adaptive forlygter, fuld led forlygter, led baglygter, tagræling, områdebelysning, automatgear, ratgearskifte, varme i rat, motorkabinevarmer, fjernb. centrallås, fartbegrænser, udv. temp. måler, aut. nedbl. bakspejl, sædevarme, 4x el-ruder, automatisk start/stop, el betjente døre, el betjent bagklap, elektrisk parkeringsbremse, headup display, trådløs mobilopladning, dab+ radio, musikstreaming via bluetooth, navigation, android auto, sd kortlæser, aux tilslutning, håndfrit til mobil, apple carplay, usb-a tilslutning, regnsensor, semi-automatisk parkeringssystem, 360° kamera, bakkamera, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, skiltegenkendelse, træthedsregistrering, isofix, fjernlysassistent, lygtevasker, airbag, esp, vognbaneassistent, automatisk nødbremsesystem, automatisk lys, blindvinkelsassistent, auto hold, 3 zone klima, adaptiv fartpilot med kø-assistent', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/f0c273c8-4cb4-4c70-b8e2-c5b86b0ad737.jpeg?class=S400X400', 'Haderslev', 'Syd- og Sønderjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7015446', '2026-11-21', 144900, 82000, 'VW Polo 1,0 TSi 115 Highline DSG 5d. | 115 HK | Automatgear | Adaptiv fartpilot | 23,4 km/l | Frisk nysynet & nyserviceret 🚗

Flot og veludstyret VW Polo Highline med 115 HK og DSG automatgear. En komfortabel og økonomisk hatchback med et højt udstyrsniveau og bl.a. adaptiv fartpilot, 2-zoners klima, Apple CarPlay, Android Auto og parkeringssensorer for og bag.

✔ Frisk nysynet d. 01-10-2026 & nyserviceret – klar til mange nye kilometer
✔ 115 HK – god kombination af motorkraft og komfort
✔ DSG automatgear – nem og komfortabel kørsel
✔ 23,4 km/l – god brændstoføkonomi
✔ 760 kr. halvårlig ejerafgift – lave løbende omkostninger
✔ Adaptiv fartpilot – holder automatisk afstand til forankørende
✔ Highline-model – højt udstyrsniveau med fokus på komfort og sikkerhed

🔹 Nummerpladeoperatør – vi kan registrere bilen, så du kan køre hjem i den omgående!

🔥 UDSTYR – KOMFORT & SIKKERHED 🔥
✔ Kørecomputer & multifunktionsrat – nem betjening og overblik over bilens informationer
✔ Læderrat – komfortabelt og godt greb
✔ Stofindtræk & højdejusterbare forsæder – god siddekomfort
✔ Splitbagsæde – fleksibel bagagerumsplads
✔ Alufælge – flot og sporty udseende
✔ El-sidespejle m. varme – praktisk i koldt vejr
✔ Tågelygter & LED-kørelys – god synlighed og moderne udtryk
✔ Mørktonede ruder bag – giver ekstra komfort og et flot udtryk
✔ DSG automatgear – bløde og komfortable gearskift
✔ Centrallås & fjernbetjent centrallås – nem og sikker adgang
✔ Fartbegrænser & adaptiv fartpilot – øget komfort og afslappet kørsel
✔ Sædevarme – ekstra komfort på kolde dage
✔ 4x el-ruder – nem betjening af alle sideruder
✔ Automatisk start/stop – bidrager til lavere brændstofforbrug
✔ 2-zoners klimaanlæg – behagelig og individuel temperaturstyring
✔ Håndfri telefoni & musikstreaming via Bluetooth – nem forbindelse til mobilen
✔ Android Auto & Apple CarPlay – nem adgang til apps, navigation og musik
✔ USB-A tilslutning – praktisk tilslutning og opladning af enheder
✔ Parkeringssensorer for og bag – ekstra hjælp ved parkering
✔ Isofix – sikker montering af autostol
✔ Automatisk lys – praktisk automatisk belysning efter forholdene
✔ Airbags – ekstra beskyttelse ved kollision
✔ Antispin & ESP – øget stabilitet og sikkerhed
✔ Automatisk nødbremsesystem – kan hjælpe med at undgå eller begrænse en kollision

💰 Attraktiv finansiering tilbydes – med og UDEN udbetaling
📞 Kontakt os eller kom forbi – vi finder en løsning der passer til din økonomi!


🔹 Mulighed for tilkøb af CarGarantie i 12, 24 eller 36 måneder
✔ Få ekstra tryghed med udvidet garanti på din nye bil
📞 Spørg os om mulighederne – vi hjælper gerne med at finde den rigtige løsning

Fuld udstyrsliste ⬇️

kørecomputer, multifunktionsrat, læderrat, stofindtræk, højdejust. forsæder, splitbagsæde, alufælge, el-sidespejle m/varme, tågelygter, led kørelys, mørktonede ruder i bag, automatgear, centrallås, fjernb. centrallås, fartbegrænser, sædevarme, 4x el-ruder, automatisk start/stop, 2 zone klima, adaptiv fartpilot, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, usb-a tilslutning, parkeringssensor (bag), parkeringssensor (for), isofix, automatisk lys, airbag, antispin, esp, automatisk nødbremsesystem


💰 Finansiering kan tilbydes – kontakt os for nærmere information!
✅ Hurtig godkendelse – ingen skjulte gebyrer
✔ Mulighed for billig bilforsikring

🚗 VI TAGER GERNE DIN BIL I BYTTE!

🔹 Medlem af Autobranchen – din garanti for en tryg handel
🔹 Nummerpladeoperatør – vi kan registrere bilen, så du kan køre hjem i den omgående!
🔹 Attraktive priser på brugte kvalitetsbiler

📅 ÅBNINGSTIDER:

🕒 Man–tors: 9.30–17.00
🕒 Fredag: 9.30–17.00
🚪 Lørdag: Lukket
🕒 Søndag: 11.00–15.00

📍 Bilnord – Din bil i fremtiden!
📍 Gammel Roskildevej 3, 3650 Ølstykke
📞 47172424
📧 info@bilnord.dk

🌐 Se flere biler på: www.bilnord.dk

🚗 KOM OG PRØVEKØR I DAG – FØRST TIL MØLLE!

Forbehold for tastefejl, udstyrsafvigelser samt at garantivilkår kan afvige fra dansk standard og variere per model.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/58069693-2bb9-4fe7-ae8a-2d84cec7acac.jpg?class=S400X400', 'Ølstykke', 'Nordsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7061207', '2026-11-21', 59900, 87000, 'kørecomputer, højdejust. forsæder, stofindtræk, splitbagsæde, alufælge, el-sidespejle, automatisk start/stop, centrallås, sædevarme, el-ruder, fjernb. centrallås, udv. temp. måler, aircondition, fast hastighed, musikstreaming via bluetooth, cd/radio, navigation, aux tilslutning, håndfrit til mobil, usb-a tilslutning, isofix, 8 airbags, antispin, esp, dæktryksmåler
Evt. bytte. ekskl. lev. Billig finansiering. Kan finansieres til 0kr. i udbetaling. Husk MitId. Vi laver gerne forhåndsansøgning

 Da vi forsøger at tilpasse åbningstider efter kundernes behov., Ring/sms venligst på 21644869 inden fremmøde, så vi kan have bilen klar.

Vi har Nummerplader på lager, så kør hjem samme dag med bilen.,,', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/bac0a5d6-b7eb-4779-8eb7-db06b133b882.jpeg?class=S400X400', 'Odder', 'Østjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6862370', '2026-11-21', 259900, 12000, 'Velholdt og velkørende VW T-Roc 1,5 TSi 150 Style DSG med Apple carplay og Android auto. Service historik fra Aut. VW Forhandler. Bemærk km.

Bemærk highlights som:
✅ Automatgear
✅ Nøglefri start
✅ Adaptiv fartpilot
✅ 2 zone klima
✅ Trådløs Apple carplay og android auto
✅ El betjent bagklap
✅ Bakkamera med Parkeringssensor for og bag

🚘Udstyr🚘
kørecomputer, multifunktionsrat, læderrat, stofindtræk, højdejust. forsæder, splitbagsæde, 16" alufælge, el-sidespejle m/varme, tagræling, automatgear, varme i rat, 2 zone klima, fjernb.  centrallås, nøglefri tænding, adaptiv fartpilot, bakkamera, sædevarme, 4x el-ruder, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, el betjent bagklap, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, isofix, træthedsregistrering

🏦 Finansiering
Vi tilbyder attraktiv finansiering via Santander Finans eller Accept Auto

🛡️ Forsikring
Vi hjælper gerne med et uforpligtende tilbud på bilforsikring gennem If

🕒 Åbningstider
Mandag–Torsdag: 09:00–17:00
Fredag: 09:00–16:00
Lørdag: 10:00–15:00

📞 Book fremvisning eller prøvetur
For at sikre at bilen står klar og ikke er solgt, anbefaler vi at booke tid:
Tlf.: 55 77 89 92
Mail: info@lqa.dk
Web: loenquistauto.dk

*Forbehold for taste- og trykfejl samt solgte varer.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/43a12075-f980-4e93-9c9a-db37738fcf67.jpg?class=S400X400', 'Næstved', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6874733', '2026-11-21', 69900, 186000, 'Oplysninger fra DMR: Fjernbetjent centrallås, El-ruder for, Climatic, Læderrat, Tågeforlygter m. kurvelys, City Emergency Brake, Sædevarme foran, Gearknop og håndbremsearm i læder, Elektrisk indstillelige og elopvarmede sidespejle, Regnsensor, LED-kørelys, Smartphoneintegration med USB, Radio "Composition Phone", 6 højtalere, Klapnøgle, 2 stk., Bagsæderyglæn, nedklappeligt (asymetrisk delt), Interiørbelysning, Kørecomputer, Letmetalfælge, 17" PCD Fører assistent pakke, PDR Tagpakke, PS8 Sportspakke.', 'Forhandler', NULL, 'Silkeborg', 'Østjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7051599', '2026-11-21', 529990, 1000, '🔥 VW T-ROC R-LINE 🔥
Oplev den nye Volkswagen T-Roc R-Line – en moderne og sporty SUV, der kombinerer et skarpt design med høj komfort, massere af teknologi og en fantastisk køreoplevelse!

🎨 Pure White med Sort tag
💰 Pris: 529.900 kr.
📊 Kilometerstand: 1.000 km

NY VW T-ROC R-LINE KAN PRIVATLEASAES FRA KR. 2.995.- OM MÅNEDEN MED KR. 10.000.- I UDBETALING OG 10.000KM/ÅR INKL. ANHÆNGERTRÆK.
*Gælder så længe laver haves

Højdepunkter:
✅ Matrix LED-forlygter (IQ Light)
✅ Digitalt cockpit
✅ Apple CarPlay & Android Auto
✅ Adaptiv fartpilot
✅ Anhængertræk - elektrisk frigørende
✅ 360* Parkeringssensorer
✅ Bakkamera
✅ Vognbaneassistent
✅ Front Assist
✅ Variabel bagagerumsbund 
✅ Multifunktionelt læderrat m. varme
✅ Black Style pakke
✅ 3-zonet klimaanlæg
✅ El-foldbare sidespejle m. varme
✅ Ambient belysning
✅ Elektrisk bagklap
✅ Og meget mere!

Kontakt salgsafdelingen ved interesse.
📞 43 99 66 26
📧 729_salg@vw-tmc.dk

💰 Vi tilbyder finansiering med 0 kr. i udbetaling samt forsikring.

En Volkswagen T-Roc R-Line er det oplagte valg til dig, der ønsker en næsten ny SUV med sporty design, moderne teknologi og masser af komfort. 

Med kun 1.000 km på tælleren får du her en bil, der fremstår tæt på fabriksny – men til en attraktiv pris.

Der tages forbehold for eventuelle indtastnings- og trykfejl.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/2ca2b649-aedc-487f-bb3c-15b440381e37.jpeg?class=S400X400', 'Taastrup', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7033508', '2026-11-21', 234800, 81000, 'Vinterpakke, digitalt cockpit, multifunktionsrat, læderrat, 2 zone klima, adaptiv fartpilot, dab+ radio, håndfrit til mobil, apple carplay, android auto, usb-c tilslutning, bakkamera, parkeringssensor (for), parkeringssensor (bag), dæktryksmåler, isofix, automatisk lys, 6 airbags, esp, antispin, 4x el-ruder, sædevarme, udv. temp. måler, aut. nedbl. bakspejl, automatgear, aftageligt træk, tagræling, mørktonede ruder i bag, el-sidespejle m/varme, 16" alufælge, højdejust. forsæder, 7 personers, fjernb. centrallås', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/695395b7-4bc6-47cb-96a5-b7d0ec40776b.jpeg?class=S400X400', 'Svinninge', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7051596', '2026-11-21', 229900, 48000, '💡 SÆRLIGT UDSTYR PÅ DENNE BIL 🚗
✅ Automatgear
✅ Elektrisk bagklap
✅ Alcantara og dellæder kabine
✅ Adaptiv fartpilot
✅ 2-zonet klimaanlæg
✅ Sædevarme for
✅ Bakkamera
✅ P-Sensor for og bag

💡 ANDERSEN BILER TILBYDER 💡
✔️ Attraktiv finansiering med eller uden udbetaling
✔️ Bilforsikring med fordelagtige vilkår også til nystartet bilister
✔️ Udvidet Bilgaranti kan tilkøbes
✔️ Stort udvalg af ekstraudstyr, feks. SUVO-undervognsbehandling, vinterhjul osv.
✔️ Nem vurdering af din brugte bil - vi tager meget gerne din nuværende bil i bytte – ønsker du en forhåndsvurdering, så send os et 3-4 billeder og km. stand, samt. reg. Nummer og kort beskrivelse af bilen.

💡 PRISEN ER INKLUSIV LEVERINGSOMKOSTNINGER! 💡
🕒 Åbent alle hverdage fra 9:00-17:30 og søndag kl. 11.00 – 16.00 🕒

12V udtag, Aircondition, Android Auto, Apple CarPlay, Automatgear, Bakkamera, Bluetooth, Centrallås, Digital instrumentering, El-foldbare spejle, El-håndbremse, Elruder for/bag, Fartpilot adaptiv, Håndfri telefon, Klimaanlæg 2-zoner, Kørecomputer, Multifunktionsrat, Navigation, Nøglefri start, Parkeringssensor for/bag, Radio, Regnsensor, Servo, Sædevarme for, USB-C tilslutning, 17" Alufælge, LED baglygter, LED forlygter, Metallak, Tonede ruder, Alcantara-kabine, Armlæn, Dellæder kabine, Højdejusterbart førersæde, Højdejusterbart passagersæde, Kopholder, Læderrat, Multijusterbart rat, Rat m. varme, Airbag, ABS, Alarm, Antispin, Auto hold, ESP, Isofix, Selestrammer, Selealarm', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/82507cae-0471-4f3c-906d-ec47a3cd42b3.jpeg?class=S400X400', 'Søborg', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6847331', '2026-11-21', 179990, 56000, '🌟 Adaptiv fartpilot • GTI - Styling  • Fuld Led  🌟

💥 Kontakt os i dag og book en prøvetur – så sørger vi for, at bilen står klar til dig! 💥
________________________________________
✅ Vi er en del af 100% Autotjek – din garanti for en tryg bilhandel.

🟢 PLUS-PAKKEN – Kun 2.995 kr.
Ved tilkøb af vores populære PLUS-pakke får du:
✔️ Nysynet
✔️ Nyserviceret
✔️ Inkl. nummerplader

🔒 TRYGHEDSPAKKE – Kun 4.995,-
Ved tilkøb af vores Tryghedspakke får du:
✔️ PLUS-PAKKEN!
✔️ 46-punkts 100% Autotjek-tjek, udført hos FDM testcenter!
✔️ 1 års Fragus GoSafe Premium Garanti
Mulighed for forlængelse af garantien op til 48 måneder! *
________________________________________
🔹 HIGHLIGHTS:
⭐️ GTI - Styling 
⭐️ Adaptiv fartpilot
⭐️ fuld LED lygter
⭐️ Apple CarPlay & Android Auto
⭐️ Digitalt cockpit
⭐️ 3-zone klimaanlæg
⭐️ Sædevarme foran
⭐️ Front Assist
⭐️ P-sensor
⭐️ Keyless
________________________________________
📞 Ring eller skriv allerede i dag – vi glæder os til at hjælpe dig godt videre!

Forbehold for tastefejl og at bilen kan være solgt.

*Brugtbilsforsikringen kan tegnes i op til 48 måneder fra købsdatoen, afhængigt af bilens alder og kilometerstand ved køb. Ligeledes er dækningsgraden afhænger af bilens alder og kilometerstand ved levering. Spørg os for at høre, hvad der gælder for netop denne bil.


, kørecomputer, multifunktionsrat, læderindtræk, sportssæder, højdejust. forsæder, ambiente belysning, pilotsæder, digitalt cockpit, stofindtræk, højdejust. førersæde, alufælge, fuld led forlygter, led kørelys, led baglygter, aircondition, 3 zone klima, centrallås, nøglefri tænding, adaptiv fartpilot med kø-assistent, 4x el-ruder, fartpilot, fjernb. centrallås, fuldaut. klima, 2 zone klima, nøglefri adgang, adaptiv fartpilot, sædevarme, el-ruder, musikstreaming via bluetooth, android auto, apple carplay, håndfrit til mobil, dab radio, parkeringssensor (for), parkeringssensor (bag), airbag, esp, auto hold, stemmebetjening, antispin, fjernlysassistent, isofix, automatisk lys, vognbaneassistent, skiltegenkendelse', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/db1057d5-b338-4f7d-a944-54fa0e0167a3.jpg?class=S400X400', 'Næstved', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7037564', '2026-11-21', 174900, 43000, '🚘 SUPER FED VW Polo  TIL HURTIG LEVERING! 🚘

🔹Ascot Grey


HIGHLIGHTS:
🔹LED forlygter -  
🔹Adaptiv fartpilot 
🔹Lane Assist
🔹Front assist inkl. City Emergency Brake
🔹Klimaanlæg, Climatronic med 2-zoner 
🔹Multifunktionssportslæderrat 
🔹Blind spot sensor
🔹App-Connect inkl. Wireless Apple Carplay og Android Auto

🚘 Hos Semler Mobility Risskov tilbyder vi altid følgende:

🔵 FINANSIERING:
Vi tilbyder altid attraktive finansieringsløsninger både med og uden udbetaling. Kontakt os for tilbud tilpasset din økonomi.

🔵 BYTTEBIL: Vi tager alle biler i bytte uanset mærke, stand og km.

kørecomputer, bagagerumsdækken, multifunktionsrat, læderrat, højdejust. førersæde, splitbagsæde, el-klapbare sidespejle m/varme, el-sidespejle m/varme, tågelygter, led baglygter, led kørelys, fuld led forlygter, mørktonede ruder i bag, automatgear, fjernb. centrallås, centrallås, udv. temp. måler, aut. nedbl. bakspejl, sædevarme, automatisk start/stop, 2 zone klima, adaptiv fartpilot, dab radio, dab+ radio, håndfrit til mobil, musikstreaming via bluetooth, apple carplay, android auto, dæktryksmåler, automatisk lys, airbag, esp, antispin, vognbaneassistent, blindvinkelsassistent', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/9d494763-3095-4a73-9174-6b858d0c0dcd.jpeg?class=S400X400', 'Risskov', 'Østjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7051545', '2026-11-21', 31995, 166000, 'FIN VW UP SÆLGES SOM ET AFHENTNINGSTILBUD!

VI LUKKER KL. 16.00 FREDAG D. 20 NOVEMBER GRUNDET JULEFROKOST!

• Bemærk bilen står på eksternt lager så kontakt os inden en evt. fremvisning.

BEMÆRK:
• NÆSTE SYN: 07.08.2027
• MODELÅR 2017
• AIRCONDITION
• LED KØRELYS
• FJERNBETJENT CENTRALLÅS
• EL-RUDER I FOR
• AUTOMATISK LYS
• FARVE: HVID

BILEN SÆLGES ENGROS TIL CVR UDEN GARANTI OG REKLAMATIONSRET!

Et “afhentningstilbud” hos Kring & Nielsen er en bil vi typisk har fået ind i bytte, med salget af en af vores salgsklare biler. Bilen kan være fin og velkørende, men er udenfor vores standard segment af salgsbiler - typisk på grund af alder eller kørte km. Bilen er ikke blevet gennemgået eller tjekket hos os, hvorfor den sælges som den står uden garanti eller reklamationsret til CVR. Det er derfor den kan købes billigere end tilsvarende i markedet. Hvis du ønsker at kunne reklamere efterfølgende, skal du købe en af vores salgsklarebiler.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/6053f0bf-6869-48c8-beb8-50187c5824b1.jpeg?class=S400X400', 'Horsens', 'Østjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6985932', '2026-11-21', 139900, 198000, 'Sælges til CVR nr uden garanti pga. af alder. 

Bilen er i fin stand 

-4 Motion (4-hjulstræk)
-Anhængertræk til 2000 kg
-Adaptiv fartpilot
-Vognbane assistent
-Bakkamera inkl. Park Assist
-DK navigationspakke
-Multifunktionsrat med varme

Alle service registreret i VW''s digitale servicebog, gode sommerdæk monteret, brugte vinterhjul medfølger også

, kørecomputer, dobbelt bagagerumsbund, multifunktionsrat, alcantaraindtræk, splitbagsæde, alufælge, el-sidespejle m/varme, el-klapbare sidespejle, tagræling, fuldaut. klima, fjernb. centrallås, udv. temp. måler, sædevarme, automatisk start/stop, adaptiv fartpilot, håndfrit til mobil, navigation, bakkamera, parkeringssensor (bag), parkeringssensor (for), vognbaneassistent

Vores engrosbiler er afhentningstilbud på biler, som Carplace har fået i bytte og som falder uden for vores sortiment på grund af km og alder.

Der er derfor nogle forbehold, man skal være opmærksomme på:

✅Bilerne sælges kun som afhentningstilbud til CVR-nummer
✅Bilerne sælges uden garanti og reklamationsret
✅Bilerne kan besigtiges og prøvekøres med forudgående aftale
✅Der tages ikke biler i bytte på vores engrosbiler
✅Det er ikke muligt at finansiere en engrosbil, du skal derfor selv stå for dette
✅Du er velkommen til at kontakte os for spørgsmål, men du skal forvente en høflig selvbetjening på disse bilen', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/cf7e0154-a49c-4255-aefa-1c49e3f2726f.jpg?class=S400X400', 'Hillerød', 'Nordsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6981934', '2026-11-21', 181900, 108000, 'Attraktiv T-Roc - Automatgear, Sort Himmel, Dellæder, Økonomisk, Rummelig og Høj Indstigning 

Highlights:
✅ Træk
✅ Apple Carplay/Android Auto
✅ Bakkamera
✅ Adaptiv Fartpilot
✅ Digitalt Cockpit
✅ 2- Zone Klimanlæg
✅ Parkeringssensor For & Bag
✅ Nøglefri Adgang 
✅ Nøglefri Strat/Stop
✅ Fuld LED Forlygter
✅ Automatisk Lys
✅ LED Kørelys
✅ Varme i rat
✅ Vognbaneassistent
✅ Blindvinkelsassistent
✅ Automatisk nødbremsesystem

Vi Tilbyder:
💰 Attraktiv Finansiering Med Og UDEN Udbetaling
💎 Garanti Løsninger Helt Op Til 48mdr.
🚗 Tager Gerne Din Bil I Bytte

VI ER MEDLEM AF DANSK BILBRANCHERÅD - DIN SIKKERHED FOR EN TRYG BILHANDEL!

BILEN LEVERES:
✅ NYSYNET
✅ NY SERVICERET
✅ KLARGJORT
✅ INKL. NUMMERPLADER
✅ PRIS INKL. ALT

kørecomputer, DIGITAL COCKPIT, bagagerumsdækken, multifunktionsrat, læderrat, DELLÆDERINDTRÆK, højdejust. forsæder, justerbar lændestøtte, splitbagsæde, MØRTK LOFTBEKLÆDNING, 18" alufælge, el-klapbare sidespejle m/varme, tågelygter, LED kørelys, FULD LED FORLYGTER, kurvelys, LED baglygter, tagræling, TONEDE RUDER I BAG, TRÆK, AUTOMATGEAR, VARME I RAT, aircondition, fuldaut. klima, 2 ZONE KLIMA, fjernb. centrallås, NØGLEFRI ADGANG, NØGLEFRI TÆNDING, fartpilot, adaptiv fartpilot,  ADAPTIV FARTPILOT MED KØ-ASSISTENT,  AUT. NEDBL. BAKSPEJL, udv. temp. måler, sædevarme, 4x el-ruder, automatisk start/stop, EL BETJENT BAGKLAP, elektrisk parkeringsbremse, cd, radio, NAVIGATION VIA APPLE CARPLAY/ANDROID AUTO, håndfrit til mobil, musikstreaming via bluetooth, ANDROID AUTO, APPLE CARPLAY, sd kortlæser, usb-a tilslutning, REGNSENSOR, BAKKAMERA, PARKERINGSSENSOR FOR OG BAG, dæktryksmåler, TRÆTHEDSREGISTRERING, isofix, AUTOMATISK LYS, FJERNLYSASSISTENT, airbag, 6 airbags, antispin, esp, VOGNBANEASSISTENT, BLINDVINKELSASSISTENT, automatisk nødbremsesystem, auto hold', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/34930f2f-3495-43ab-9e8d-1ec0973ac9fe.jpg?class=S400X400', 'Køge', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7042096', '2026-11-21', 194900, 65000, '🔧 Udstyrshighlights
• 	Adaptiv fartpilot 
• 	Automatgear
• 	Panorama el-soltag
• 	Bakkamera
• 	Blindvinkelsassistent
• 	Nøglefri tænding & adgang
• 	Apple Carplay / Android Auto

Automatgear, Fuldaut. klima, 2 zone klima, Fjernb. centrallås, Nøglefri adgang, Nøglefri tænding, Adaptiv fartpilot, Udv. temp. måler, Sædevarme, 4x el-ruder, Regnsensor, Bakkamera, Parkeringssensor (bag), Parkeringssensor (for), Dæktryksmåler, Træthedsregistrering, Isofix, Automatisk lys, Fjernlysassistent, Airbag, Antispin, ESP, Vognbaneassistent, Blindvinkelsassistent, Automatisk nødbremsesystem, DAB radio, Navigation, Håndfrit til mobil, Musikstreaming via bluetooth, Android Auto, Apple CarPlay, USB-C tilslutning, Kørecomputer, Digitalt cockpit, Bagagerumsdækken, Multifunktionsrat, Læderrat, Stofindtræk, Højdejust. forsæder, Splitbagsæde, 17" Alufælge, El-sidespejle, El-sidespejle m/varme, El-klapbare sidespejle, El-klapbare sidespejle m/varme, LED kørelys, Fuld LED forlygter

💰 Finansiering tilbydes – også uden udbetaling!
         – ring for pris på netop denne bil.

Mulighed for tilkøb af op til 36 måneders garanti hos 
Bilgården Hostrup A/S

📞 Kontakt os
📱 Ring: 22 10 29 26
📧 Mail: simon@bilgaardenhostrup.dk

🕘 Åbningstider – Salgsafdelingen
Hverdage: 10.00 – 18.00
Weekend: 11.00 – 17.00
📍 Vi er beliggende kun 10 minutters kørsel nord for Aalborg.
🚗 De fleste af vores biler står klar til omgående levering.
🔎 Se flere biler på: www.bilgaardenhostrup.dk', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/6c273b39-e4df-4f15-a53e-642a5e63e0ee.jpeg?class=S400X400', 'Sulsted', 'Nordjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7051477', '2026-11-21', 134900, 126000, 'Velholdt VW T-Roc Style med adaptiv fartpilot, bakkamera, 2 zone Climatronic og meget meget mere..

Landsdækkende GO SAFE Premium garanti tilbydes til denne bil:
✅ 24 mdr. kr. 7.495,-
✅ 36 mdr. kr. 9.995,-

-Deep Black perleeffekt
-16" alufælge
-Adaptiv fartpilot
-Lane Assist (vognbaneassistent)
-Front Assist (nødbremse)
-Bakkamera
-Parkeringssensor for og bag
-Climatronic 2 zone klimaanlæg
-Sædevarme
-Læderrat med varme
-Lys- og synspakke
-Tågelygter med kurvelys
-Krompakke
-Composition Media med 8" skærm
-App Connect (Apple CarPlay / Android Auto)
-Tagræling

Alufælge, 16" alufælge, tagræling, multifunktionsrat, læderrat, varme i rat, stofindtræk, højdejust. forsæder, justerbar lændestøtte, sædevarme, splitbagsæde, isofix, centrallås, fjernb. centrallås, 4x el-ruder, aut. nedbl. bakspejl, el-sidespejle m/varme, led kørelys, tågelygter, automatisk lys, regnsensor, fartbegrænser, vognbaneassistent, automatisk nødbremsesystem, træthedsregistrering, bakkamera, parkeringssensor (for), parkeringssensor (bag), dæktryksmåler, automatisk start/stop, kørecomputer, håndfrit til mobil, app integration, usb-a tilslutning, esp, adaptiv fartpilot, bagagerumsdækken, mørktonede ruder i bag, 2 zone klima, dab+ radio, musikstreaming via bluetooth, navigation, android auto, apple carplay

Navigation kan benyttes igennem App connect.

🏦 Vi tilbyder finansiering med og uden udbetaling.

Kontakt os, så laver vi hurtigt en beregning. 🖥 carplace.dk - 📞 69 155 888

Den annonceret pris er inkl. leveringsomkostninger, ekskl. nummerpladegebyr kr. 1680,-', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/cf7e0154-a49c-4255-aefa-1c49e3f2726f.jpg?class=S400X400', 'Hillerød', 'Nordsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6879600', '2026-11-21', 189900, 131000, '🚘 VW Golf I 1,6 Cabriolet 2d – Klassiker i særklasse, absolut rustfri, totalrestaureret og lavt kilometertal 🚘

💰 Vi tilbyder finansiering med og uden udbetaling via Santander, AL Finans, Resurs Bank og Accept Auto. Kontakt os for et uforpligtende tilbud.

Specifikationer
⭐ Første registrering: 15-01-1985
⭐ Kilometerstand: 131.000 km
⭐ Drivmiddel: Benzin
⭐ Motorydelse:
⭐ Gearkasse: Manuelt gear
⭐ Veteransyn: Leveres nysynet (dermed syn i 8 år og frem)
⭐ Pris: 189.900 kr.

Interiør
🧠 Kørecomputer
🛞 Multifunktionsrat
🛞 Læderrat
🪑 Læderindtræk
🪑 Sportsæder

Eksteriør
🛞 16" alufælge
🚘 Cabriolet

Komfort
⚙️ Manuelt gear

Multimedie
📻 CD/radio

Øvrigt
✅ Samme ejer i lidt over 30 år
✅ Importeret fra Schweiz
✅ Absolut ingen rust
✅ Undervognsbehandlet hver 5. år
✅ Totalrenoveret og gennemrestaureret
✅ Sæder ompolstret i original stil
✅ 5 lag klarlak
✅ Motor går sundt og fejlfrit
✅ Ny kobling i 2025
✅ Olieservice overholdt årligt
✅ Kun kørt 131.000 km
✅ Tidligere ejer er pensioneret mekaniker (82 år)
✅ Meget velholdt både mekanisk og kosmetisk
✅ Veteranstatus (lav afgift og forsikring)
✅ Ideel som investering eller entusiastbil

Nummerplader
🛞 Nummerplader kan tilkøbes for 1.500 kr.

Byttebiler
🔄 Vi tager gerne din bil i bytte – uanset kilometerstand, alder og pris.

Fremvisninger
📹 Samtlige biler kan videofremvises – enten live eller i form af videofiler tilsendt.

Levering
🚛 Vi kan levere køretøjet til hele Danmark – også til øerne. Prisen afhænger af distancen. Kontakt os gerne for pris og leveringstid.

Kontakt
📞 Salgsafdelingen kan træffes direkte på 28681851 eller på vores hovednummer 8696 0202 – vi står klar til at besvare spørgsmål, booke prøvetur eller arrangere fremvisning.

🕒 Åbningstider
Mandag til fredag: 09.00-17.00
Lørdag: Lukket
Søndag: 11.00-16.00

Lokation
📍 Mølle Auto - Bjerringbro
Løvskal Landevej 39
8850 Bjerringbro', 'Forhandler', NULL, 'Bjerringbro', 'Østjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7033326', '2026-11-21', 449000, 10000, 'BEMÆRK:
✅LED Performance forlygter
✅Sportskomfort forsæder
✅Bagklap med el-betjening samt Easy open/close
✅Climatronic klimaanlæg med 3 zoner

, digitalt cockpit, multifunktionsrat, læderrat, delkunstlæderindtræk, sportssæder, højdejust. forsæder, justerbar lændestøtte, splitbagsæde, ambiente belysning, alufælge, 18" alufælge, el-klapbare sidespejle m/varme, led kørelys, fuld led forlygter, led baglygter, mørktonede ruder i bag, automatgear, varme i rat, centrallås, fjernb. centrallås, nøglefri adgang, nøglefri tænding, fartbegrænser, varme i forrude, udv. temp. måler, sædevarme, 4x el-ruder, el betjente døre, el betjent bagklap, elektrisk parkeringsbremse, trådløs mobilopladning, 3 zone klima, adaptiv fartpilot, cd/radio, dab+ radio, navigation, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, internet, usb-c tilslutning, alarm, regnsensor, automatisk parkeringssystem, parkeringssensor (bag), parkeringssensor (for), bakkamera, dæktryksmåler, skiltegenkendelse, isofix, automatisk lys, airbag, db. airbags, esp, antispin, vognbaneassistent, blindvinkelsassistent, automatisk nødbremsesystem, stemmebetjening, auto hold, automatisk nødassistent', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/74222afe-8db2-4d31-9722-3c1119507411.jpeg?class=S400X400', 'Odense V', 'Fyn');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7061150', '2026-11-21', 99900, 64000, 'Fartpilot,, bakkamera, parkeringssensor (bag), kørecomputer, bagagerumsdækken, dobbelt bagagerumsbund, multifunktionsrat, læderrat, stofindtræk, højdejust. førersæde, splitbagsæde, el-sidespejle m/varme, led kørelys, tågelygter, fjernb. centrallås, udv. temp. måler, sædevarme, el-ruder, automatisk start/stop, aircondition, dæktryksmåler, isofix, automatisk lys, vognbanecentrering  -  BEMÆRK  2021 MODEL - 65 HK. MOTOR - REG. 1. GANG 12/2020', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/002eb52b-0b9d-4a6a-8b5d-d9e87524116a.jpg?class=S400X400', 'Hjørring', 'Nordjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7033296', '2026-11-21', 229900, 85100, '🚗 BLIV GODT KØRENDE FOR EN LAV MÅNEDLIG YDELSE OG FOR 0 KR I UDBETALING 💰

🚗 Altid Over 500 gode brugte biler på lager – to afdelinger i Køge & Slagelse

📞 KONTAKT: *Book din prøvekørsel på telefon 56 63 52 52 eller mail direkte på 📧 mail - mpbiler@live.dk
💻 www.mpbiler.dk

🚘 Vi tager alle biler i bytte.

⭐ Highlight af udstyr ⭐

⛽️ OPGIVET TIL 17,3 KM/L

✔️ AUTOMATGEAR M. RATGEARSKIFTE
✔️ APPLE CARPLAY & ANDROID AUTO
✔️ SEMI-AUTOMTISK PARKERINGSSYSTEM
✔️ BAKKAMERA
✔️ PARKERINGSSENSOR FOR & BAG
✔️ 18" ALUFÆLGE
✔️ DIGITAL COCKPIT
✔️ ADAPTIV FARTPILOT
✔️ 2-ZONE KLIMAANLÆG
✔️ USB TILSLUTNING
✔️ LED FOR- & BAGLYGTER
⚡️ 1.220,- KR HALVÅRLIG I GRØN EJERAFGIFT

🔶 INKLUDERET I BILENS PRIS:
🛠 Mekanisk gennemgang, klargøring, syn.

Udstyrsliste:
kørecomputer, digitalt cockpit, multifunktionsrat, læderrat, stofindtræk, højdejust. førersæde, splitbagsæde, mørk loftbeklædning, ambiente belysning, 18" alufælge, el-klapbare sidespejle, tågelygter, led kørelys, fuld led forlygter, mørktonede ruder i bag, automatgear, ratgearskifte, fjernb. centrallås, nøglefri adgang, nøglefri tænding, aut. nedbl. bakspejl, udv. temp. måler, sædevarme, 4x el-ruder, automatisk start/stop, elektrisk parkeringsbremse, trådløs mobilopladning, 2 zone klima, adaptiv fartpilot, dab radio, navigation, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, usb-c tilslutning, semi-automatisk parkeringssystem, bakkamera, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, træthedsregistrering, isofix, automatisk lys, fjernlysassistent, airbag, antispin, esp, vognbaneassistent, blindvinkelsassistent, automatisk nødbremsesystem, automatisk nødassistent

💵 Markedets mest attraktive finansieringsmuligheder, 𝐦𝐞𝐝 & 𝐮𝐝𝐞𝐧 𝐮𝐝𝐛𝐞𝐭𝐚𝐥𝐢𝐧𝐠
📆 Hurtig sagsbehandling – Mulighed for at få bilen med hjem samme dag

⚙️ Samarbejde med CarGarantie – Danmarks absolut bedste forsikring med dækning i hele Europa, samt frit værkstedsvalg.

🔋Vi tilbyder ladeløsninger gennem Clever & LOOAD.

⏱️ Åbningstider :
Mandag - fredag 09:00 - 17:30
Lørdag & Søndag 10:00 - 16:00

🏠 Tangmosevej 100 - 4600 køge

📞 56 63 52 52

🟠 Angivne finansieringsforslag er med forbehold for renteændring og kreditgodkendelse.

🟠 Der tages forbehold for tastefejl 🟠', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/adc407f7-5ec8-4cb8-90ea-84661f0faf6a.jpg?class=S400X400', 'Køge', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7023480', '2026-11-21', 39900, 164000, 'KAN FINANSIERES MED 0,- I UDBETALING

🚗 DA BILER | VW TAKE UP! 1.0 60 HK – 3-DØRS

2015 · BENZIN · 60 HK

━━━━━━━━━━━━━━━━━━
💰 LAVPRIS / DETAILPRIS

Lavpris: 29.900 kr.
Detailpris: 39.900 kr.

DETAILPRIS 
-12 MÅNEDERS GARANTI!
-24 MÅNEDERS REKLAMATIONSRET!
- NYSERVICERET!

LAVPRIS 
- Se betingelserne for de to priser på billede nr. 2.

Vi tilbyder bilen til både lavpris og detailpris, så du selv kan vælge den løsning, der passer bedst til dine behov.
━━━━━━━━━━━━━━━━━━
⭐ BILENS HIGHLIGHTS

• Syn frem til April 2027
• El-ruder
• Garmin skærm med navigation og bluetooth
• Fyldt servicebog med seneste service i Maj 2026!
━━━━━━━━━━━━━━━━━━

🛡️ MEDLEM AF AUTOBRANCHEN DANMARK

DA BILER er medlem af Autobranchen Danmark.

Du handler hos en etableret og branchetilknyttet bilforhandler, der arbejder professionelt og efter branchens gældende regler og standarder.
━━━━━━━━━━━━━━━━━━
🔧 VORES EKSTRA SERVICES

✓ Brugtbilstest – kan arrangeres efter aftale
✓ Nysyn – 1.499 kr.
✓ Service – 999 kr.
✓ 25% rabat på PAVA-undervognsbehandling
✓ Video af bilen kan fremsendes efter ønske
✓ CarGarantie kan tilkøbes på udvalgte modeller

Syn & reparationer:
Vi kan sørge for syn af bilen og dækker omkostningerne til syn samt eventuelle nødvendige reparationer i forbindelse med synet.

Gælder ikke biler, hvor det i annoncen specifikt fremgår, at bilen leveres nysynet – disse leveres naturligvis nysynet til den annoncerede pris.
━━━━━━━━━━━━━━━━━━
🔄 HAR DU EN BIL I FORVEJEN?

Vi tager gerne din bil i bytte – uanset årgang og stand.
━━━━━━━━━━━━━━━━━━
🔑 NUMMERPLADER PÅ STEDET

Vi er godkendt nummerpladeoperatør og kan derfor udlevere nummerplader direkte hos os.

Nummerplader: 1.400 kr.
━━━━━━━━━━━━━━━━━━
📍 FIND OS HER

DA BILER
Egeskovvej 147
7000 Fredericia

📞 41 12 88 88
✉️ dabileraps@gmail.com

Åbningstider
Mandag–fredag: 10:00–17:00
Lørdag–søndag: 11:00–16:00
Weekend kun efter aftale

Kontakt os i dag for en prøvekørsel.

Der tages forbehold for tastefejl og eventuelle fejl i annoncen.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/17710186-c7a2-4bc1-b662-89ed93a5ad17.jpeg?class=S400X400', 'Fredericia', 'Syd- og Sønderjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7015208', '2026-11-21', 72990, 119000, 'Ring for besigtigelse! - VW Up! 1,0 MPi 60 Move Up!

119.000 km.

🏎️ Auto-House Køge🏎️
📞 56 63 32 44📞

Udvalgt udstyr:
✔ Service er overholdt
✔ Parkeringssensor bag
✔ Sædevarme
✔ Fuldautomatisk klimaanlæg
✔ Musikstreaming via bluetooth

Udstyrsliste:
bagagerumsdækken, læderrat, multifunktionsrat, stofindtræk, højdejust. førersæde, el-sidespejle m/varme, led kørelys, tågelygter, fuldaut. klima, fjernb. centrallås, udv. temp. måler, sædevarme, el-ruder, dab radio, håndfrit til mobil, musikstreaming via bluetooth, parkeringssensor (bag), isofix, automatisk lys, airbag, antispin, esp, stemmebetjening', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/e530c83b-0253-4401-97ce-58428dec8e68.jpg?class=S400X400', 'Køge', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6942663', '2026-11-21', 99900, 119000, '🚗 Velholdt VW Golf Variant Comfortline – Komfort, plads og køreglæde i én pakke! ✨

Leder du efter en rummelig og økonomisk stationcar med høj komfort og masser af praktisk udstyr? Så er denne flotte VW Golf VII 1.4 TSI 122 Comfortline Variant et oplagt valg. Her får du en velkørende familiebil med den stærke 122 hk benzinmotor, høj komfort og et flot udstyrsniveau.

🔝 UDSTYRSHIGHLIGHTS ✨

🚘 Komfortline udstyrsvariant
❄️ 2-zonet Climatronic klimaanlæg
🅿️ Parkeringssensor for og bag
🔥 Sædevarme foran
🛋️ Komfortsæder med højdejustering
🧤 Lædermultifunktionsrat
🌧️ Regnsensor
💡 Lys- & Vision-pakke med automatisk lys
🚦 Tågelygter med statisk kurvelys
🚗 Fartpilot med hastighedsbegrænser
🪞 El-indklappelige og el-justerbare sidespejle
🛒 Tagræling i sort
📦 Variabelt bagagerum med dobbelt bund og bagagerumsnet
🔊 Composition Colour radio med SD-kortlæser og 8 højttalere
👶 ISOFIX på bagsæder

🧡 Kundeløfter – din tryghed hos Autocentralen

Vi tilbyder vores kunder den absolut største tryghed i en bilhandel:

👍 REDRIVE - Alle vores biler har gennemgået en kosmetisk og teknisk klargøring og gennemgået på en lang række kontrolpunkter inden køb og levering

👍 FINANSIERING - Vi tilbyder fast- og variabel rente, med- og uden udbetaling, kort- eller lang løbetid… Kort og godt vi tilpasser finansieringen dine ønsker og behov

👍 FORSIKRING - Vi arbejder sammen med mange af de bedste forsikringsselskaber og tilbyder en forsikringsløsning, hvor prisen er lav – og dækningen god!

👍 SERVICEAFTALE - Ønsker du serviceaftale så tilbyder vi flere forskellige løsninger – alt afhængig af bilen og dine ønsker

👍 FRAGUS AUTODRIVE - Ønsker du mere end købelovens bestemmelser, så har vi mulighed for at tilbyde dig yderligere dækninger, således du trygt kan køre i bilen i mange år

👁‍🗨 Se yderligere omkring denne fantastiske bil nedenfor. Kontakt os og hør mere – eller endnu bedre kom forbi og oplev bilen!

, kørecomputer, bagagerumsdækken, dobbelt bagagerumsbund, multifunktionsrat, stofindtræk, højdejust. førersæde, højdejust. forsæder, justerbar lændestøtte, splitbagsæde, alufælge, 15" alufælge, el-sidespejle, el-sidespejle m/varme, el-klapbare sidespejle, el-klapbare sidespejle m/varme, tågelygter, tagræling, aircondition, fuldaut. klima, 2 zone klima, køl i handskerum, centrallås, fjernb. centrallås, fartpilot, aut. nedbl. bakspejl, udv. temp. måler, sædevarme, el-ruder, 4x el-ruder, automatisk start/stop, elektrisk parkeringsbremse, cd, sd kortlæser, regnsensor, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, isofix, automatisk lys, airbag, 7 airbags, antispin, esp, auto hold', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/9ed0f7c3-7bda-426b-b58d-6fef60dc93b9.jpeg?class=S400X400', 'Ishøj', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('6967252', '2026-11-21', 114700, 156000, '🚗 BLIV GODT KØRENDE FOR EN LAV MÅNEDLIG YDELSE OG FOR 0 KR I UDBETALING 💰

⭐ Highlight af udstyr ⭐

✔️ ADAPTIV FARTPILOT
✔️ AIRCONDITION / 2 ZONE KLIMAANLÆG
✔️ PARKERINGSSENSOR FOR & BAG
✔️ AUTOMATISK LYS
✔️ BLUETOOTH
✔️ TÅGELYGTER
✔️ SÆDEVARME
✔️ ANHÆNGERTRÆK TIL 1400KG

⛽ 22,0 KM/L
💵 800.- KR HALVÅRLIG GRØN EJERAFGIFT

🔶 INKLUDERET I BILENS PRIS:
🛠 Mekanisk gennemgang, klargøring, syn & service.

kørecomputer, bagagerumsdækken, multifunktionsrat, læderrat, stofindtræk, højdejust. førersæde, højdejust. forsæder, splitbagsæde, alufælge, 16" alufælge, el-sidespejle, el-sidespejle m/varme, el-klapbare sidespejle, el-klapbare sidespejle m/varme, tågelygter, led kørelys, træk, aftageligt træk, aircondition, fuldaut. klima, 2 zone klima, centrallås, fjernb. centrallås, fartpilot, adaptiv fartpilot, aut. nedbl. bakspejl, udv. temp. måler, sædevarme, el-ruder, 4x el-ruder, automatisk start/stop, elektrisk parkeringsbremse, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, usb-a tilslutning, regnsensor, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, isofix, automatisk lys, airbag, antispin, esp, automatisk nødbremsesystem, stemmebetjening.

🚗 Altid Over 500 gode brugte biler på lager – to afdelinger i Køge & Slagelse
💵 Markedets mest attraktive finansieringsmuligheder, 𝐦𝐞𝐝 & 𝐮𝐝𝐞𝐧 𝐮𝐝𝐛𝐞𝐭𝐚𝐥𝐢𝐧𝐠
🤝
⚙️ Samarbejde med CarGarantie – Danmarks absolut bedste forsikring med dækning i hele Europa, samt frit værkstedsvalg.

📞 KONTAKT:
*Book din prøvekørsel på telefon 21 99 07 05 eller mail direkte på 📧 mail - Slagelse@mpbiler.dk - 💻 www.mpbiler.dk

🚘 Vi tager alle biler i bytte.

⏱️ Åbningstider :
Mandag - fredag 09:00 - 17:30
Lørdag & Søndag 10:00 - 16:00

🏠 Teknikvej 1 4200 Slagelse

📞 21 99 07 05

🟠 Angivne finansieringsforslag er med forbehold for renteændring og kreditgodkendelse.

🟠 Der tages forbehold for taste fejl 🟠', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/d1971435-23de-414d-b7ef-ff5ef26a29ab.jpg?class=S400X400', 'Slagelse', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7015159', '2026-11-21', 199900, 93000, 'Flot og særdeles veludstyret Volkswagen T-Roc 1.5 TSI Sport med 150 hk, 7-trins DSG-automatgear og forhjulstræk. Bilen står i den flotte Deep Black Pearlescent og er udstyret med Black Style-pakke samt sorte 19" Suzuka alufælge, som giver bilen et markant og sportsligt udtryk.     


⭐ 150 HK / 110 kW
⭐ 7-TRINS DSG AUTOMATGEAR
⭐ DEEP BLACK PEARLESCENT
⭐ BLACK STYLE-PAKKE
⭐ 19" SUZUKA ALUFÆLGE I SORT
⭐ ADAPTIV FARTPILOT ACC MED STOP & GO
⭐ BLIND SPOT MONITOR PLUS
⭐ LANE ASSIST
⭐ REAR TRAFFIC ALERT
⭐ BAKKAMERA
⭐ PARKERINGSSENSORER FOR OG BAG
⭐ KEYLESS ACCESS
⭐ ELEKTRISK BAGKLAP
⭐ SÆDEVARME FOR
⭐ 2-ZONERS AIR CARE CLIMATRONIC
⭐ DIGITAL COCKPIT PRO
⭐ NAVIGATION – DISCOVER MEDIA
⭐ APP-CONNECT WIRELESS
⭐ APPLE CARPLAY / ANDROID AUTO
⭐ LED-FORLYGTER
⭐ LIGHT ASSIST
⭐ FRONT ASSIST
⭐ AUTOMATISK NØDBREMSE
⭐ SKILTEGENKENDELSE
⭐ KØREPROFILVALG
⭐ EL-FOLDBARE OG OPVARMEDE SIDESPEJLE
⭐ MØRKTONEDE RUDER BAG
⭐ SPORTSSÆDER
⭐ SPORTSMULTIFUNKTIONSRAT MED SKIFTEPADDLER
⭐ SORT HIMMELBEKLÆDNING
⭐ SORT TAGRÆLING  

Udstyr
✅ 1.5 TSI benzinmotor
✅ 110 kW / 150 hk
✅ 7-trins DSG-automatgear
✅ Forhjulstræk
✅ Køreprofilvalg
✅ Start/stop-system med regenerativ bremsning
✅ 19" Suzuka alufælge i sort
✅ 225/40 R19 dæk
✅ Deep Black Pearlescent
✅ Black Style-pakke
✅ Sportssæder foran
✅ Sædevarme foran
✅ Højdejusterbare forsæder
✅ Lændestøtte foran
✅ Nedfældeligt passagersæderyglæn
✅ Sportsmultifunktionslæderrat
✅ Skiftepaddler ved rattet
✅ Sort himmelbeklædning
✅ Adaptiv fartpilot ACC
✅ Stop & Go
✅ Hastighedsbegrænser
✅ Blind Spot Monitor Plus
✅ Lane Assist / vognbaneassistent
✅ Rear Traffic Alert
✅ Front Assist
✅ Automatisk nødbremse
✅ Fodgængerregistrering
✅ Proaktiv passagerbeskyttelse
✅ Skiltegenkendelse
✅ Træthedsregistrering
✅ Bakkamera
✅ Parkeringssensorer foran
✅ Parkeringssensorer bag
✅ Keyless Access
✅ Elektrisk bagklap
✅ LED-forlygter
✅ Light Assist / fjernlysassistent
✅ LED-kørelys
✅ LED-baglygter
✅ Tågelygter foran
✅ Kurvelys
✅ Coming Home / Leaving Home
✅ Regnsensor
✅ El-justerbare sidespejle
✅ El-foldbare sidespejle
✅ Opvarmede sidespejle
✅ Automatisk nedblændeligt bakspejl
✅ Mørktonede ruder bag
✅ Sorte tagrælinger
✅ Digital Cockpit Pro
✅ Navigation – Discover Media
✅ Streaming & Internet
✅ DAB+ radio
✅ Stemmestyring
✅ App-Connect
✅ Trådløs Apple CarPlay
✅ Trådløs Android Auto
✅ Mobiltelefoninterface
✅ USB-C
✅ 6 højttalere
✅ 2-zoners Air Care Climatronic
✅ Ambientebelysning
✅ Variabel bagagerumsbund
✅ Midterarmlæn foran
✅ Midterarmlæn bag
✅ ISOFIX
✅ Dæktrykskontrol
✅ Elektronisk parkeringsbremse
✅ Auto Hold
✅ Hill Start Assist
✅ We Connect / We Connect Plus forberedt  

Vi tilbyder:
🔵 Attraktiv finansiering med eller uden udbetaling via AL Finans og Santander.
🔵 Mulighed for leasing på udvalgte modeller.
🔵 Udvidet garanti via GoSafe FRAGUS – vælg mellem 24, 36 eller 48 måneder.
🔵 Attraktive forsikringsløsninger med mulighed for månedlig betaling.
🔵 Hjælp til ladeløsninger gennem Clever, Looad, OK og Norlys.

Vi er den seriøse bilhandler – medlem af:
✅ DBFU
✅ DBFU''s Brugtbilgarantifond
✅ Dansk Bilbrancheråd
✅ Autobranchen Danmark  

Vi tilbyder også:
✅ Eget værksted – medlem af Castrol Service
✅ 15 mand på værkstedet
✅ Vi servicerer alle bilmærker og udfører alle typer reparationer og service
✅ Godkendt skadeværksted for alle forsikringsselskaber
✅ Eget pladeværksted
✅ Eget dækcenter
✅ Dækopbevaring  

ℹ️ Bemærk: Der tages forbehold for eventuelle tastefejl samt udstyrsmæssige afvigelser. Ved importbiler kan udstyr afvige fra danske standardmodeller.

📞 Kontakt og åbningstider
📆 Book gerne tid til fremvisning – så står bilen klar, og du undgår at køre forgæves.
🕒 Mandag–Fredag: 09.00–17.00 | Søndag: 11.00–15.00  
🌐 Se alle biler på: www.michaels-automobiler.dk,', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/eddfcb59-aa01-4f3b-a9d7-d987b5e843b1.jpeg?class=S400X400', 'Varde', 'Syd- og Sønderjylland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7051398', '2026-11-21', 234900, 44000, 'Bilens farve: Deep Pearl Black (Sortmetal)

Sporty og veludstyret VW T-Roc R-Line med et lavt kilometertal. Den er opgivet til 15,3 km/l og koster kr. 1.220 i halvårlig grøn ejerafgift. Af udstyr kan bla. nævnes følgende:

- Aftageligt anhængertræk op til 1.500kg
- Automatisk parkeringssystem
- Sommer- og vinterhjul på alufælge (Medfølger til prisen)
- IQ.Light LED for- og baglygter
- Virtuelt Cockpit/Digital Instrumentering
- Adaptiv fartpilot
- El-bagklap
- Apple Carplay og Android Auto
- Bakkamera
- Parkeringssensor, for og bag. 
- Sædevarme
- Læderrat med varme
- 19'''' alufælge
- Parkeringssensorer, for og bag
- 2-zone klimaanlæg
- DAB-radio
- El-ruder, for og bag
- Automatisk nødbremse
- Vejbaneassistent

Og meget, meget mere.

Bilen leveres nyserviceret og er synet 25/02-2026

Mulighed for tilkøb af udvidet brugtvognsgaranti; 
12 måneder: kr. 5.995
24 måneder: kr. 7.995

Vi tager naturligvis gerne din gamle bil i bytte, og vi kan også være behjælpelige med forsikring. 

Der tages forbehold for tastefejl.

Øvrigt udstyr: 
19" Alufælge, Anhængertræk aftageligt, Fuld LED forlygter, LED baglygter, Mørktonede ruder bag, Metallak, Tagræling, Tågelygter, 12V udtag, 230V udtag, Aircondition, Android Auto, App integration, Apple CarPlay, Automatgear, Bakkamera, Bluetooth, Centrallås, DAB radio, Digital instrumentering, El-foldbare spejle m. varme, El-håndbremse, Elektrisk bagklap, Elruder for/bag, Fartpilot adaptiv, Håndfri telefon, Infocenter, Klimaanlæg 2-zoner, Kørecomputer, Multifunktionsrat, Nøglefri start, Parkeringssensor for/bag, Ratgearskifte, Regnsensor, Servo, Stemmebetjening, Sædevarme for, Automatisk parkeringssystem, USB stik, Rat m. varme, Armlæn, Dellæder kabine, Højdejusterbart førersæde, Højdejusterbart passagersæde, Justerbart rat, Kopholder, Læderrat, Multijusterbart rat, Trådløs Apple Carplay/ Android Auto, ABS, Airbag, Alarm, Antispin, Auto hold, Automatisk nødbremsesystem, Automatisk nødopkald, ESP, Isofix, Selealarm, Selestrammer, Startspærre,', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/874118aa-f58f-4265-b262-4931b3a61496.jpeg?class=S400X400', 'Rødovre', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7033243', '2026-11-21', 139900, 184000, 'BEMÆRK:
• 20" alufælge
• Aftageligt træk
• Fuld led forlygter ''HIGH'' m. led kørelys
• Digitalt cockpit
• Sportssæder i dellæderindtræk
• Adaptiv fartpilot
• Varme i rat og sæder
• El indst. forsæder m. massage i førersæde 
• Apple carplay & android auto
• DK LED pakke
• DK navigationspakke
• R-Line eksteriør pakke
• Navigation Discover Media

Byttebil der sælges engros:

Engrosbiler er afhentning/lavpristilbud på biler, som vi har fået i bytte og som falder uden for vores sortiment på grund af alder og kilometer.

Vær derfor opmærksom på følgende:
⭐️ Bilerne sælges kun som til CVR-nummer uden garanti og reklamationsret.

⭐️Forvent høflig selvbetjening, du står selv for mekanisk/kosmetisk gennemgang.

⭐️ Bilerne kan besigtiges, prøvekøres og evt. lånes med til andet værksted til biltjek mod forgående aftale med os.

⭐️ Du er velkommen til at kontakte os for spørgsmål, men tit har vi ikke flere informationer end dem der står i annoncen.


ØVRIG BESKRIVELSE:
multifunktionsrat, el-klapbare sidespejle m/varme, mørktonede ruder i bag, automatgear, fjernb. centrallås, nøglefri tænding, nøglefri adgang, udv. temp. måler, aut. nedbl. bakspejl, 4x el-ruder, 3 zone klima, navigation, håndfrit til mobil, musikstreaming via bluetooth, parkeringssensor (for), parkeringssensor (bag), bakkamera, regnsensor, isofix, fjernlysassistent, vognbaneassistent, automatisk nødbremsesystem, kørecomputer, højdejust. forsæder, læderrat, splitbagsæde

Man-fre: 09.00-17.30
Lør: Lukket.
Søn/ udvalgte helligdage: 11.00-16.00

Vi tager forbehold for tryk- og tastefejl.

Kontakt os for mere info på Info@niels-biler.dk eller på tlf: 35125959 📞', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/148c44f3-b1d6-4365-965f-032e566da50c.jpeg?class=S400X400', 'Taastrup', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7055702', '2026-11-21', 44900, 98000, 'Kun 98.000 km, én ejer fra ny og komplet servicebog. Denne VW Golf VI 1,6 Comfortline er meget velholdt og nysynet. En praktisk 5-dørs Golf med sædevarme, aircondition og god plads til hverdagen.

Udstyr
* Sædevarme og aircondition
* Læderrat og stofindtræk
* 4 elruder og fjernbetjent centrallås
* El-sidespejle med varme
* Regnsensor, automatisk lys og tågelygter
* Radio med cd-afspiller
* Isofix, airbags, antispin og ESP

Populære tilvalg:
Undervognsbehandling: Kr. 2.995,-

Finansiering tilbydes med attraktive vilkår. Helt ned til 0kr i udbetaling!
Vi tager gerne din nuværende bil i bytte.

Kontakt os for yderligere information, fremvisning eller prøvekørsel:
📧 info@nordicbilcenter.dk
📞 30 30 91 81

læderrat, stofindtræk, el-sidespejle m/varme, tågelygter, fjernb. centrallås, centrallås, 4x el-ruder, sædevarme, aircondition, cd/radio, regnsensor, automatisk lys, airbag, isofix, antispin, esp', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/5b9719a5-d27a-492f-8183-34e1c5f669c5.jpeg?class=S400X400', 'Rødovre', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7009707', '2026-11-21', 194800, 120000, '✅✅✅✅✅✅
◼️ 12/24/36/48 MDR UDVIDET GARANTI TILBYDES
◼️ BILEN LEVERES NYSYNET
◼️ BILEN LEVERES NYSERVICERET
◼️ PROFESSIONELT KLARGJORT

🤝 Vi tilbyder fleksibel finansiering gennem bl.a. Santander, Accept Auto og AL Finans!

🚗 VW POLO 1,0 TSI 110 R-LINE DSG 5D – 120.000 KM
📅 Årgang: 2023
⛽ OPGIVET TIL 20,9 KM/L

🚗 HIGHLIGHTS AF UDSTYR:
⭐️ R-LINE INTERIØR & EKSTERIØR
⭐️ DSG AUTOMATGEAR
⭐️ DIGITALT COCKPIT
⭐️ ADAPTIV FARTPILOT
⭐️ TRAVEL ASSIST
⭐️ PARK ASSIST

Deep sort perleeffekt, kørecomputer, digitalt cockpit, bagagerumsdækken, R-Line interiør & eksteriør, multifunktionsrat, læderrat, stofindtræk, delalcantaraindtræk, højdejust. forsæder, splitbagsæde, mørk loftbeklædning, alufælge, 17" alufælge, el-klapbare sidespejle m/varme, tågelygter, led kørelys, fuld led forlygter, kurvelys, led baglygter, automatgear, fjernb. centrallås, udv. temp. måler, sædevarme, 4x el-ruder, automatisk start/stop, aircondition, adaptiv fartpilot, dab radio, håndfrit til mobil, musikstreaming via bluetooth, android auto, apple carplay, usb-c tilslutning, regnsensor, parkeringssensor (bag), parkeringssensor (for), dæktryksmåler, træthedsregistrering, automatisk lys, isofix, airbag, antispin, esp, vognbaneassistent, blindvinkelsassistent, Travel Assist, auto hold, automatisk nødbremsesystem, park Assist.

📍 AUTOONE ROSKILDE
Københavnsvej 103
4000 Roskilde

🕒 ÅBNINGSTIDER
Mandag – fredag: 10:00 – 17:00
Lørdag: Lukket
Søndag: 12:00 – 16:00

📞 Kontakt os gerne på +45 22 11 44 44, for yderligere information, finansiering eller en prøvetur.

AUTOONE – VI GLÆDER OS TIL AT BYDE DIG VELKOMMEN!', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/32dc4422-0387-45fc-83ae-1a6657209cac.jpeg?class=S400X400', 'Roskilde', 'Syd- og Vestsjælland');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7060929', '2026-11-21', 194900, 30000, '🚗 Volkswagen T-Cross 1,5 TSI EVO ACT Style Team DSG 150HK 5d 7g Automatgear - BEMÆRK! BILEN HAR KUN KØRT 30.000KM OG STÅR SOM NY - TRÆKKROG ER OGSÅ MONTERET ! MÅ TRÆKKE 1.200KG PÅ KROGEN.

Kort fortalt: Volkswagen T-Cross Style Team er en kompakt SUV, der kombinerer et højt indstigningsniveau, god komfort og masser af praktisk udstyr. Med 150 HK, automatgear og et lækkert udstyrsniveau er den oplagt til både hverdagens køreture, pendling og længere ture.
T-Cross er udstyret med den stærke 1,5 TSI EVO ACT-motor og 7-trins DSG-automatgear, som giver en komfortabel og behagelig køreoplevelse. Her får du blandt andet adaptiv fartpilot, Apple CarPlay, Android Auto, trådløs mobilopladning, sædevarme, bakkamera og parkeringssensorer foran og bagpå. En veludstyret SUV med masser af komfort og moderne teknologi.
Bilen står klar hos Andersen Biler Ballerup, Energi Vej 4. Vi tager naturligvis gerne din nuværende bil i bytte.
Vi tilbyder også mulighed for tilkøb af udvidet brugtvognsgaranti for ekstra tryghed.
Advarsel!! Det koster penge at låne penge. Bilen er mulig at finansiere
Vigtigt udstyr:
✓ 7-trins DSG automatgear
✓ Apple CarPlay
✓ Android Auto
✓ Adaptiv fartpilot
✓ Bakkamera
✓ Parkeringssensor for og bag
✓ Klimaanlæg
✓ Sædevarme foran
✓ Trådløs mobilopladning
✓ MirrorLink
✓ Multifunktionsrat
✓ Multijusterbart rat
✓ Fartbegrænser
✓ Elruder for og bag
✓ El-spejle med varme
✓ Fjernbetjent centrallås
✓ USB-C tilslutning
✓ Radio
✓ Anhængertræk
✓ Alufælge
✓ LED kørelys
✓ LED baglygter
✓ Vejbaneassistent

For fremvisning er du meget velkommen til at kigge forbi butikken, eller ring på 44 44 00 10 for nærmere aftale.
Der tages forbehold for tastefejl.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/a30fe3d1-438d-4f23-b126-af9a9d4e3ec4.jpeg?class=S400X400', 'Ballerup', 'København');
INSERT INTO price_history (carid, scrapedate, price, mileage, description, seller_type, dealer_logo, city, region) VALUES ('7014989', '2026-11-21', 79900, 182000, 'kørecomputer, multifunktionsrat, læderrat, højdejust. førersæde, alufælge, el-sidespejle m/varme, tågelygter, led kørelys, led baglygter, mørktonede ruder i bag, fastmonteret træk, fjernb. centrallås, udv. temp. måler, aut. nedbl. bakspejl, sædevarme, automatisk start/stop, app integration, 2 zone klima, adaptiv fartpilot, cd, dab radio, musikstreaming via bluetooth, apple carplay, usb-a tilslutning, regnsensor, dæktryksmåler, træthedsregistrering, automatisk lys, isofix, airbag, antispin, esp, engros til cvr. nr.', 'Forhandler', 'https://billeder.bilbasen.dk/bilinfo/2440cea4-ff60-4267-be7f-74547030fdc8.jpg?class=S400X400', 'Ringkøbing', 'Vestjylland');
COMMIT;
