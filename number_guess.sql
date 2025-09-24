--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    secret_number integer NOT NULL,
    number_of_guesses integer DEFAULT 0,
    user_id integer
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 788, 12, 1);
INSERT INTO public.games VALUES (2, 138, 11, 1);
INSERT INTO public.games VALUES (3, 601, 9, 1);
INSERT INTO public.games VALUES (4, 670, 7, 2);
INSERT INTO public.games VALUES (5, 765, 766, 3);
INSERT INTO public.games VALUES (6, 84, 85, 3);
INSERT INTO public.games VALUES (7, 699, 700, 4);
INSERT INTO public.games VALUES (8, 471, 472, 4);
INSERT INTO public.games VALUES (9, 55, 58, 3);
INSERT INTO public.games VALUES (10, 155, 156, 3);
INSERT INTO public.games VALUES (11, 835, 836, 3);
INSERT INTO public.games VALUES (12, 914, 15, 5);
INSERT INTO public.games VALUES (13, 992, 13, 7);
INSERT INTO public.games VALUES (14, 44, 9, 1);
INSERT INTO public.games VALUES (15, 337, 338, 101);
INSERT INTO public.games VALUES (16, 812, 813, 101);
INSERT INTO public.games VALUES (17, 873, 874, 102);
INSERT INTO public.games VALUES (18, 374, 375, 102);
INSERT INTO public.games VALUES (19, 712, 715, 101);
INSERT INTO public.games VALUES (20, 331, 332, 101);
INSERT INTO public.games VALUES (21, 576, 577, 101);
INSERT INTO public.games VALUES (22, 207, 208, 103);
INSERT INTO public.games VALUES (23, 713, 714, 103);
INSERT INTO public.games VALUES (24, 622, 623, 104);
INSERT INTO public.games VALUES (25, 909, 910, 104);
INSERT INTO public.games VALUES (26, 755, 758, 103);
INSERT INTO public.games VALUES (27, 644, 645, 103);
INSERT INTO public.games VALUES (28, 310, 311, 103);
INSERT INTO public.games VALUES (29, 199, 200, 105);
INSERT INTO public.games VALUES (30, 539, 540, 105);
INSERT INTO public.games VALUES (31, 795, 796, 106);
INSERT INTO public.games VALUES (32, 942, 943, 106);
INSERT INTO public.games VALUES (33, 811, 814, 105);
INSERT INTO public.games VALUES (34, 352, 353, 105);
INSERT INTO public.games VALUES (35, 124, 125, 105);
INSERT INTO public.games VALUES (36, 78, 79, 107);
INSERT INTO public.games VALUES (37, 664, 665, 107);
INSERT INTO public.games VALUES (38, 550, 551, 108);
INSERT INTO public.games VALUES (39, 559, 560, 108);
INSERT INTO public.games VALUES (40, 309, 312, 107);
INSERT INTO public.games VALUES (41, 55, 56, 107);
INSERT INTO public.games VALUES (42, 40, 41, 107);
INSERT INTO public.games VALUES (43, 527, 9, 8);
INSERT INTO public.games VALUES (44, 298, 13, 8);
INSERT INTO public.games VALUES (45, 835, 12, 8);
INSERT INTO public.games VALUES (46, 131, 132, 109);
INSERT INTO public.games VALUES (47, 99, 100, 109);
INSERT INTO public.games VALUES (48, 750, 751, 110);
INSERT INTO public.games VALUES (49, 48, 49, 110);
INSERT INTO public.games VALUES (50, 521, 524, 109);
INSERT INTO public.games VALUES (51, 583, 584, 109);
INSERT INTO public.games VALUES (52, 745, 746, 109);
INSERT INTO public.games VALUES (53, 464, 16, 6);
INSERT INTO public.games VALUES (54, 228, 11, 6);
INSERT INTO public.games VALUES (55, 588, 589, 111);
INSERT INTO public.games VALUES (56, 701, 702, 111);
INSERT INTO public.games VALUES (57, 150, 151, 112);
INSERT INTO public.games VALUES (58, 673, 674, 112);
INSERT INTO public.games VALUES (59, 83, 86, 111);
INSERT INTO public.games VALUES (60, 800, 801, 111);
INSERT INTO public.games VALUES (61, 381, 382, 111);
INSERT INTO public.games VALUES (62, 302, 303, 113);
INSERT INTO public.games VALUES (63, 480, 481, 113);
INSERT INTO public.games VALUES (64, 186, 187, 114);
INSERT INTO public.games VALUES (65, 567, 568, 114);
INSERT INTO public.games VALUES (66, 387, 390, 113);
INSERT INTO public.games VALUES (67, 785, 786, 113);
INSERT INTO public.games VALUES (68, 37, 38, 113);
INSERT INTO public.games VALUES (69, 683, 684, 115);
INSERT INTO public.games VALUES (70, 586, 587, 115);
INSERT INTO public.games VALUES (71, 997, 998, 116);
INSERT INTO public.games VALUES (72, 554, 555, 116);
INSERT INTO public.games VALUES (73, 1000, 2, 115);
INSERT INTO public.games VALUES (74, 227, 228, 115);
INSERT INTO public.games VALUES (75, 435, 436, 115);
INSERT INTO public.games VALUES (76, 919, 920, 117);
INSERT INTO public.games VALUES (77, 118, 119, 117);
INSERT INTO public.games VALUES (78, 632, 633, 118);
INSERT INTO public.games VALUES (79, 831, 832, 118);
INSERT INTO public.games VALUES (80, 461, 464, 117);
INSERT INTO public.games VALUES (81, 72, 73, 117);
INSERT INTO public.games VALUES (82, 184, 185, 117);
INSERT INTO public.games VALUES (83, 876, 12, 8);
INSERT INTO public.games VALUES (84, 393, 394, 119);
INSERT INTO public.games VALUES (85, 995, 996, 119);
INSERT INTO public.games VALUES (86, 870, 871, 120);
INSERT INTO public.games VALUES (87, 176, 177, 120);
INSERT INTO public.games VALUES (88, 28, 31, 119);
INSERT INTO public.games VALUES (89, 343, 344, 119);
INSERT INTO public.games VALUES (90, 647, 648, 119);
INSERT INTO public.games VALUES (91, 337, 338, 121);
INSERT INTO public.games VALUES (92, 969, 970, 121);
INSERT INTO public.games VALUES (93, 683, 684, 122);
INSERT INTO public.games VALUES (94, 655, 656, 122);
INSERT INTO public.games VALUES (95, 233, 236, 121);
INSERT INTO public.games VALUES (96, 129, 130, 121);
INSERT INTO public.games VALUES (97, 174, 175, 121);
INSERT INTO public.games VALUES (98, 94, 95, 123);
INSERT INTO public.games VALUES (99, 802, 803, 123);
INSERT INTO public.games VALUES (100, 198, 199, 124);
INSERT INTO public.games VALUES (101, 474, 475, 124);
INSERT INTO public.games VALUES (102, 990, 993, 123);
INSERT INTO public.games VALUES (103, 807, 808, 123);
INSERT INTO public.games VALUES (104, 524, 525, 123);
INSERT INTO public.games VALUES (105, 331, 332, 125);
INSERT INTO public.games VALUES (106, 156, 157, 125);
INSERT INTO public.games VALUES (107, 151, 152, 126);
INSERT INTO public.games VALUES (108, 75, 76, 126);
INSERT INTO public.games VALUES (109, 940, 943, 125);
INSERT INTO public.games VALUES (110, 445, 446, 125);
INSERT INTO public.games VALUES (111, 624, 625, 125);
INSERT INTO public.games VALUES (112, 28, 29, 127);
INSERT INTO public.games VALUES (113, 212, 213, 127);
INSERT INTO public.games VALUES (114, 858, 859, 128);
INSERT INTO public.games VALUES (115, 468, 469, 128);
INSERT INTO public.games VALUES (116, 804, 807, 127);
INSERT INTO public.games VALUES (117, 970, 971, 127);
INSERT INTO public.games VALUES (118, 112, 113, 127);
INSERT INTO public.games VALUES (119, 407, 408, 129);
INSERT INTO public.games VALUES (120, 326, 327, 129);
INSERT INTO public.games VALUES (121, 399, 400, 130);
INSERT INTO public.games VALUES (122, 747, 748, 130);
INSERT INTO public.games VALUES (123, 367, 370, 129);
INSERT INTO public.games VALUES (124, 29, 30, 129);
INSERT INTO public.games VALUES (125, 923, 924, 129);
INSERT INTO public.games VALUES (126, 672, 673, 131);
INSERT INTO public.games VALUES (127, 562, 563, 131);
INSERT INTO public.games VALUES (128, 380, 381, 132);
INSERT INTO public.games VALUES (129, 931, 932, 132);
INSERT INTO public.games VALUES (130, 845, 848, 131);
INSERT INTO public.games VALUES (131, 512, 513, 131);
INSERT INTO public.games VALUES (132, 215, 216, 131);
INSERT INTO public.games VALUES (133, 681, 682, 133);
INSERT INTO public.games VALUES (134, 680, 681, 133);
INSERT INTO public.games VALUES (135, 265, 266, 134);
INSERT INTO public.games VALUES (136, 894, 895, 134);
INSERT INTO public.games VALUES (137, 403, 406, 133);
INSERT INTO public.games VALUES (138, 419, 420, 133);
INSERT INTO public.games VALUES (139, 760, 761, 133);
INSERT INTO public.games VALUES (140, 807, 808, 135);
INSERT INTO public.games VALUES (141, 719, 720, 135);
INSERT INTO public.games VALUES (142, 407, 408, 136);
INSERT INTO public.games VALUES (143, 415, 416, 136);
INSERT INTO public.games VALUES (144, 596, 599, 135);
INSERT INTO public.games VALUES (145, 522, 523, 135);
INSERT INTO public.games VALUES (146, 828, 829, 135);
INSERT INTO public.games VALUES (147, 562, 563, 137);
INSERT INTO public.games VALUES (148, 19, 20, 137);
INSERT INTO public.games VALUES (149, 918, 919, 138);
INSERT INTO public.games VALUES (150, 115, 116, 138);
INSERT INTO public.games VALUES (151, 173, 176, 137);
INSERT INTO public.games VALUES (152, 456, 457, 137);
INSERT INTO public.games VALUES (153, 419, 420, 137);
INSERT INTO public.games VALUES (154, 347, 348, 139);
INSERT INTO public.games VALUES (155, 224, 225, 139);
INSERT INTO public.games VALUES (156, 767, 768, 140);
INSERT INTO public.games VALUES (157, 333, 334, 140);
INSERT INTO public.games VALUES (158, 264, 267, 139);
INSERT INTO public.games VALUES (159, 763, 764, 139);
INSERT INTO public.games VALUES (160, 197, 198, 139);
INSERT INTO public.games VALUES (161, 590, 591, 141);
INSERT INTO public.games VALUES (162, 68, 69, 141);
INSERT INTO public.games VALUES (163, 379, 380, 142);
INSERT INTO public.games VALUES (164, 157, 158, 142);
INSERT INTO public.games VALUES (165, 660, 663, 141);
INSERT INTO public.games VALUES (166, 964, 965, 141);
INSERT INTO public.games VALUES (167, 89, 90, 141);
INSERT INTO public.games VALUES (168, 802, 803, 143);
INSERT INTO public.games VALUES (169, 926, 927, 143);
INSERT INTO public.games VALUES (170, 33, 34, 144);
INSERT INTO public.games VALUES (171, 648, 649, 144);
INSERT INTO public.games VALUES (172, 513, 516, 143);
INSERT INTO public.games VALUES (173, 247, 248, 143);
INSERT INTO public.games VALUES (174, 687, 688, 143);
INSERT INTO public.games VALUES (175, 267, 268, 145);
INSERT INTO public.games VALUES (176, 197, 198, 145);
INSERT INTO public.games VALUES (177, 666, 667, 146);
INSERT INTO public.games VALUES (178, 698, 699, 146);
INSERT INTO public.games VALUES (179, 59, 62, 145);
INSERT INTO public.games VALUES (180, 844, 845, 145);
INSERT INTO public.games VALUES (181, 960, 961, 145);
INSERT INTO public.games VALUES (182, 426, 427, 147);
INSERT INTO public.games VALUES (183, 648, 649, 147);
INSERT INTO public.games VALUES (184, 226, 227, 148);
INSERT INTO public.games VALUES (185, 766, 767, 148);
INSERT INTO public.games VALUES (186, 843, 846, 147);
INSERT INTO public.games VALUES (187, 639, 640, 147);
INSERT INTO public.games VALUES (188, 904, 905, 147);
INSERT INTO public.games VALUES (189, 363, 364, 149);
INSERT INTO public.games VALUES (190, 651, 652, 149);
INSERT INTO public.games VALUES (191, 130, 131, 150);
INSERT INTO public.games VALUES (192, 3, 4, 150);
INSERT INTO public.games VALUES (193, 588, 591, 149);
INSERT INTO public.games VALUES (194, 93, 94, 149);
INSERT INTO public.games VALUES (195, 300, 301, 149);
INSERT INTO public.games VALUES (196, 665, 666, 151);
INSERT INTO public.games VALUES (197, 210, 211, 151);
INSERT INTO public.games VALUES (198, 490, 491, 152);
INSERT INTO public.games VALUES (199, 857, 858, 152);
INSERT INTO public.games VALUES (200, 446, 449, 151);
INSERT INTO public.games VALUES (201, 262, 263, 151);
INSERT INTO public.games VALUES (202, 614, 615, 151);
INSERT INTO public.games VALUES (203, 41, 42, 153);
INSERT INTO public.games VALUES (204, 721, 722, 153);
INSERT INTO public.games VALUES (205, 53, 54, 154);
INSERT INTO public.games VALUES (206, 162, 163, 154);
INSERT INTO public.games VALUES (207, 739, 742, 153);
INSERT INTO public.games VALUES (208, 532, 533, 153);
INSERT INTO public.games VALUES (209, 796, 797, 153);
INSERT INTO public.games VALUES (210, 917, 918, 155);
INSERT INTO public.games VALUES (211, 98, 99, 155);
INSERT INTO public.games VALUES (212, 527, 528, 156);
INSERT INTO public.games VALUES (213, 881, 882, 156);
INSERT INTO public.games VALUES (214, 825, 828, 155);
INSERT INTO public.games VALUES (215, 506, 507, 155);
INSERT INTO public.games VALUES (216, 990, 991, 155);
INSERT INTO public.games VALUES (217, 506, 507, 157);
INSERT INTO public.games VALUES (218, 10, 11, 157);
INSERT INTO public.games VALUES (219, 266, 267, 158);
INSERT INTO public.games VALUES (220, 19, 20, 158);
INSERT INTO public.games VALUES (221, 664, 667, 157);
INSERT INTO public.games VALUES (222, 301, 302, 157);
INSERT INTO public.games VALUES (223, 966, 967, 157);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Zion');
INSERT INTO public.users VALUES (2, 'Jordan');
INSERT INTO public.users VALUES (3, 'user_1758576653092');
INSERT INTO public.users VALUES (4, 'user_1758576653091');
INSERT INTO public.users VALUES (5, 'Jason');
INSERT INTO public.users VALUES (6, 'Precious');
INSERT INTO public.users VALUES (7, 'Ayo');
INSERT INTO public.users VALUES (8, 'Grace');
INSERT INTO public.users VALUES (9, 'user_1758578617467');
INSERT INTO public.users VALUES (10, 'user_1758578617466');
INSERT INTO public.users VALUES (11, 'user_1758578669931');
INSERT INTO public.users VALUES (12, 'user_1758578669930');
INSERT INTO public.users VALUES (13, 'user_1758578766191');
INSERT INTO public.users VALUES (14, 'user_1758578766190');
INSERT INTO public.users VALUES (15, 'user_1758579613787');
INSERT INTO public.users VALUES (16, 'user_1758579613786');
INSERT INTO public.users VALUES (17, 'user_1758579726239');
INSERT INTO public.users VALUES (18, 'user_1758579726238');
INSERT INTO public.users VALUES (19, 'user_1758579768575');
INSERT INTO public.users VALUES (20, 'user_1758579768574');
INSERT INTO public.users VALUES (21, 'user_1758579793838');
INSERT INTO public.users VALUES (22, 'user_1758579793837');
INSERT INTO public.users VALUES (23, 'user_1758580151401');
INSERT INTO public.users VALUES (24, 'user_1758580151400');
INSERT INTO public.users VALUES (56, 'user_1758652680332');
INSERT INTO public.users VALUES (57, 'user_1758652680331');
INSERT INTO public.users VALUES (58, 'user_1758652843282');
INSERT INTO public.users VALUES (59, 'user_1758652843281');
INSERT INTO public.users VALUES (60, 'user_1758653820597');
INSERT INTO public.users VALUES (61, 'user_1758653820596');
INSERT INTO public.users VALUES (62, 'user_1758653826042');
INSERT INTO public.users VALUES (63, 'user_1758653826041');
INSERT INTO public.users VALUES (64, 'user_1758653831914');
INSERT INTO public.users VALUES (65, 'user_1758653831913');
INSERT INTO public.users VALUES (66, 'user_1758653852790');
INSERT INTO public.users VALUES (67, 'user_1758653852789');
INSERT INTO public.users VALUES (68, 'user_1758653871378');
INSERT INTO public.users VALUES (69, 'user_1758653871377');
INSERT INTO public.users VALUES (70, 'user_1758653921492');
INSERT INTO public.users VALUES (71, 'user_1758653921491');
INSERT INTO public.users VALUES (93, 'user_1758658208032');
INSERT INTO public.users VALUES (94, 'user_1758658208031');
INSERT INTO public.users VALUES (95, 'user_1758658573321');
INSERT INTO public.users VALUES (96, 'user_1758658573320');
INSERT INTO public.users VALUES (97, 'user_1758658583206');
INSERT INTO public.users VALUES (98, 'user_1758658583205');
INSERT INTO public.users VALUES (99, 'user_1758658591506');
INSERT INTO public.users VALUES (100, 'user_1758658591505');
INSERT INTO public.users VALUES (101, 'user_1758659592284');
INSERT INTO public.users VALUES (102, 'user_1758659592283');
INSERT INTO public.users VALUES (103, 'user_1758659600974');
INSERT INTO public.users VALUES (104, 'user_1758659600973');
INSERT INTO public.users VALUES (105, 'user_1758660176234');
INSERT INTO public.users VALUES (106, 'user_1758660176233');
INSERT INTO public.users VALUES (107, 'user_1758660182337');
INSERT INTO public.users VALUES (108, 'user_1758660182336');
INSERT INTO public.users VALUES (109, 'user_1758736047080');
INSERT INTO public.users VALUES (110, 'user_1758736047079');
INSERT INTO public.users VALUES (111, 'user_1758738103985');
INSERT INTO public.users VALUES (112, 'user_1758738103984');
INSERT INTO public.users VALUES (113, 'user_1758738118886');
INSERT INTO public.users VALUES (114, 'user_1758738118885');
INSERT INTO public.users VALUES (115, 'user_1758738125695');
INSERT INTO public.users VALUES (116, 'user_1758738125694');
INSERT INTO public.users VALUES (117, 'user_1758738133176');
INSERT INTO public.users VALUES (118, 'user_1758738133175');
INSERT INTO public.users VALUES (119, 'user_1758740475589');
INSERT INTO public.users VALUES (120, 'user_1758740475588');
INSERT INTO public.users VALUES (121, 'user_1758740519766');
INSERT INTO public.users VALUES (122, 'user_1758740519765');
INSERT INTO public.users VALUES (123, 'user_1758740529020');
INSERT INTO public.users VALUES (124, 'user_1758740529019');
INSERT INTO public.users VALUES (125, 'user_1758740537067');
INSERT INTO public.users VALUES (126, 'user_1758740537066');
INSERT INTO public.users VALUES (127, 'user_1758740543821');
INSERT INTO public.users VALUES (128, 'user_1758740543820');
INSERT INTO public.users VALUES (129, 'user_1758740551676');
INSERT INTO public.users VALUES (130, 'user_1758740551675');
INSERT INTO public.users VALUES (131, 'user_1758740559081');
INSERT INTO public.users VALUES (132, 'user_1758740559080');
INSERT INTO public.users VALUES (133, 'user_1758740589161');
INSERT INTO public.users VALUES (134, 'user_1758740589160');
INSERT INTO public.users VALUES (135, 'user_1758740597772');
INSERT INTO public.users VALUES (136, 'user_1758740597771');
INSERT INTO public.users VALUES (137, 'user_1758740605397');
INSERT INTO public.users VALUES (138, 'user_1758740605396');
INSERT INTO public.users VALUES (139, 'user_1758740612934');
INSERT INTO public.users VALUES (140, 'user_1758740612933');
INSERT INTO public.users VALUES (141, 'user_1758740619750');
INSERT INTO public.users VALUES (142, 'user_1758740619749');
INSERT INTO public.users VALUES (143, 'user_1758740626807');
INSERT INTO public.users VALUES (144, 'user_1758740626806');
INSERT INTO public.users VALUES (145, 'user_1758740634274');
INSERT INTO public.users VALUES (146, 'user_1758740634273');
INSERT INTO public.users VALUES (147, 'user_1758740667828');
INSERT INTO public.users VALUES (148, 'user_1758740667827');
INSERT INTO public.users VALUES (149, 'user_1758740717900');
INSERT INTO public.users VALUES (150, 'user_1758740717899');
INSERT INTO public.users VALUES (151, 'user_1758740727655');
INSERT INTO public.users VALUES (152, 'user_1758740727654');
INSERT INTO public.users VALUES (153, 'user_1758740734813');
INSERT INTO public.users VALUES (154, 'user_1758740734812');
INSERT INTO public.users VALUES (155, 'user_1758740741892');
INSERT INTO public.users VALUES (156, 'user_1758740741891');
INSERT INTO public.users VALUES (157, 'user_1758740749526');
INSERT INTO public.users VALUES (158, 'user_1758740749525');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 223, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 158, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games user_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT user_fk FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

