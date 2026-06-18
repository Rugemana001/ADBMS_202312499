--
-- PostgreSQL database dump
--

\restrict f07Ijj1TTd7WnV7noZzyqNB7c3pMN1zt8VULg1gDTadqeT0M4uUBbORBslqCLfS

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: address_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.address_type AS (
	street character varying(100),
	city character varying(50),
	country character varying(50)
);


ALTER TYPE public.address_type OWNER TO postgres;

--
-- Name: contact_info; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.contact_info AS (
	email character varying(100),
	phone character varying(20)
);


ALTER TYPE public.contact_info OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: academicevent; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.academicevent (
    event_id integer NOT NULL,
    event_name character varying(100),
    event_date date,
    location character varying(100),
    organizer_lecturer_id integer
);


ALTER TABLE public.academicevent OWNER TO postgres;

--
-- Name: academicevent_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.academicevent_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.academicevent_event_id_seq OWNER TO postgres;

--
-- Name: academicevent_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.academicevent_event_id_seq OWNED BY public.academicevent.event_id;


--
-- Name: attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attendance (
    attendance_id integer NOT NULL,
    student_id integer,
    course_id integer,
    attendance_date date,
    status character varying(20)
);


ALTER TABLE public.attendance OWNER TO postgres;

--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attendance_attendance_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.attendance_attendance_id_seq OWNER TO postgres;

--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attendance_attendance_id_seq OWNED BY public.attendance.attendance_id;


--
-- Name: classroom; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.classroom (
    classroom_id integer NOT NULL,
    room_name character varying(50),
    capacity integer
);


ALTER TABLE public.classroom OWNER TO postgres;

--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.classroom_classroom_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.classroom_classroom_id_seq OWNER TO postgres;

--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.classroom_classroom_id_seq OWNED BY public.classroom.classroom_id;


--
-- Name: course; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course (
    course_id integer NOT NULL,
    course_code character varying(20),
    course_name character varying(100) NOT NULL,
    credits integer,
    department_id integer
);


ALTER TABLE public.course OWNER TO postgres;

--
-- Name: course_course_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.course_course_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.course_course_id_seq OWNER TO postgres;

--
-- Name: course_course_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.course_course_id_seq OWNED BY public.course.course_id;


--
-- Name: courseassignment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.courseassignment (
    assignment_id integer NOT NULL,
    lecturer_id integer,
    course_id integer,
    semester character varying(20),
    academic_year character varying(20)
);


ALTER TABLE public.courseassignment OWNER TO postgres;

--
-- Name: courseassignment_assignment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.courseassignment_assignment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.courseassignment_assignment_id_seq OWNER TO postgres;

--
-- Name: courseassignment_assignment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.courseassignment_assignment_id_seq OWNED BY public.courseassignment.assignment_id;


--
-- Name: courseschedule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.courseschedule (
    schedule_id integer NOT NULL,
    course_id integer,
    classroom_id integer,
    schedule_date date,
    start_time time without time zone,
    end_time time without time zone
);


ALTER TABLE public.courseschedule OWNER TO postgres;

--
-- Name: courseschedule_schedule_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.courseschedule_schedule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.courseschedule_schedule_id_seq OWNER TO postgres;

--
-- Name: courseschedule_schedule_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.courseschedule_schedule_id_seq OWNED BY public.courseschedule.schedule_id;


--
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    department_id integer NOT NULL,
    department_name character varying(100) NOT NULL,
    faculty_id integer
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Name: department_department_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.department_department_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.department_department_id_seq OWNER TO postgres;

--
-- Name: department_department_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.department_department_id_seq OWNED BY public.department.department_id;


--
-- Name: enrollment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enrollment (
    enrollment_id integer NOT NULL,
    student_id integer,
    course_id integer,
    enrollment_date date DEFAULT CURRENT_DATE
);


ALTER TABLE public.enrollment OWNER TO postgres;

--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enrollment_enrollment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enrollment_enrollment_id_seq OWNER TO postgres;

--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enrollment_enrollment_id_seq OWNED BY public.enrollment.enrollment_id;


--
-- Name: eventparticipation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.eventparticipation (
    participation_id integer NOT NULL,
    event_id integer,
    student_id integer
);


ALTER TABLE public.eventparticipation OWNER TO postgres;

--
-- Name: eventparticipation_participation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.eventparticipation_participation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.eventparticipation_participation_id_seq OWNER TO postgres;

--
-- Name: eventparticipation_participation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.eventparticipation_participation_id_seq OWNED BY public.eventparticipation.participation_id;


--
-- Name: faculty; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.faculty (
    faculty_id integer NOT NULL,
    faculty_name character varying(100) NOT NULL
);


ALTER TABLE public.faculty OWNER TO postgres;

--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.faculty_faculty_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.faculty_faculty_id_seq OWNER TO postgres;

--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.faculty_faculty_id_seq OWNED BY public.faculty.faculty_id;


--
-- Name: laboratory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.laboratory (
    lab_id integer NOT NULL,
    lab_name character varying(50),
    capacity integer
);


ALTER TABLE public.laboratory OWNER TO postgres;

--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.laboratory_lab_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.laboratory_lab_id_seq OWNER TO postgres;

--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.laboratory_lab_id_seq OWNED BY public.laboratory.lab_id;


--
-- Name: laboratoryallocation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.laboratoryallocation (
    allocation_id integer NOT NULL,
    lab_id integer,
    course_id integer,
    allocation_date date
);


ALTER TABLE public.laboratoryallocation OWNER TO postgres;

--
-- Name: laboratoryallocation_allocation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.laboratoryallocation_allocation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.laboratoryallocation_allocation_id_seq OWNER TO postgres;

--
-- Name: laboratoryallocation_allocation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.laboratoryallocation_allocation_id_seq OWNED BY public.laboratoryallocation.allocation_id;


--
-- Name: person; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.person (
    person_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    address public.address_type,
    contact public.contact_info,
    phone_numbers text[]
);


ALTER TABLE public.person OWNER TO postgres;

--
-- Name: lecturer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lecturer (
    employee_number character varying(20),
    department_id integer,
    specialization character varying(100)
)
INHERITS (public.person);


ALTER TABLE public.lecturer OWNER TO postgres;

--
-- Name: person_person_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.person_person_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.person_person_id_seq OWNER TO postgres;

--
-- Name: person_person_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.person_person_id_seq OWNED BY public.person.person_id;


--
-- Name: researchproject; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.researchproject (
    project_id integer NOT NULL,
    project_title character varying(200),
    metadata jsonb,
    lecturer_id integer,
    start_date date,
    end_date date
);


ALTER TABLE public.researchproject OWNER TO postgres;

--
-- Name: researchproject_project_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.researchproject_project_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.researchproject_project_id_seq OWNER TO postgres;

--
-- Name: researchproject_project_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.researchproject_project_id_seq OWNED BY public.researchproject.project_id;


--
-- Name: researchsupervision; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.researchsupervision (
    supervision_id integer NOT NULL,
    project_id integer,
    student_id integer,
    lecturer_id integer
);


ALTER TABLE public.researchsupervision OWNER TO postgres;

--
-- Name: researchsupervision_supervision_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.researchsupervision_supervision_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.researchsupervision_supervision_id_seq OWNER TO postgres;

--
-- Name: researchsupervision_supervision_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.researchsupervision_supervision_id_seq OWNED BY public.researchsupervision.supervision_id;


--
-- Name: resource; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.resource (
    resource_id integer NOT NULL,
    resource_name character varying(100),
    resource_type character varying(50),
    department_id integer
);


ALTER TABLE public.resource OWNER TO postgres;

--
-- Name: resource_resource_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.resource_resource_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.resource_resource_id_seq OWNER TO postgres;

--
-- Name: resource_resource_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.resource_resource_id_seq OWNED BY public.resource.resource_id;


--
-- Name: student; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student (
    student_number character varying(20),
    department_id integer,
    registration_date date DEFAULT CURRENT_DATE
)
INHERITS (public.person);


ALTER TABLE public.student OWNER TO postgres;

--
-- Name: academicevent event_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academicevent ALTER COLUMN event_id SET DEFAULT nextval('public.academicevent_event_id_seq'::regclass);


--
-- Name: attendance attendance_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance ALTER COLUMN attendance_id SET DEFAULT nextval('public.attendance_attendance_id_seq'::regclass);


--
-- Name: classroom classroom_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom ALTER COLUMN classroom_id SET DEFAULT nextval('public.classroom_classroom_id_seq'::regclass);


--
-- Name: course course_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course ALTER COLUMN course_id SET DEFAULT nextval('public.course_course_id_seq'::regclass);


--
-- Name: courseassignment assignment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courseassignment ALTER COLUMN assignment_id SET DEFAULT nextval('public.courseassignment_assignment_id_seq'::regclass);


--
-- Name: courseschedule schedule_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courseschedule ALTER COLUMN schedule_id SET DEFAULT nextval('public.courseschedule_schedule_id_seq'::regclass);


--
-- Name: department department_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department ALTER COLUMN department_id SET DEFAULT nextval('public.department_department_id_seq'::regclass);


--
-- Name: enrollment enrollment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment ALTER COLUMN enrollment_id SET DEFAULT nextval('public.enrollment_enrollment_id_seq'::regclass);


--
-- Name: eventparticipation participation_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventparticipation ALTER COLUMN participation_id SET DEFAULT nextval('public.eventparticipation_participation_id_seq'::regclass);


--
-- Name: faculty faculty_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty ALTER COLUMN faculty_id SET DEFAULT nextval('public.faculty_faculty_id_seq'::regclass);


--
-- Name: laboratory lab_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory ALTER COLUMN lab_id SET DEFAULT nextval('public.laboratory_lab_id_seq'::regclass);


--
-- Name: laboratoryallocation allocation_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratoryallocation ALTER COLUMN allocation_id SET DEFAULT nextval('public.laboratoryallocation_allocation_id_seq'::regclass);


--
-- Name: lecturer person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturer ALTER COLUMN person_id SET DEFAULT nextval('public.person_person_id_seq'::regclass);


--
-- Name: person person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.person ALTER COLUMN person_id SET DEFAULT nextval('public.person_person_id_seq'::regclass);


--
-- Name: researchproject project_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.researchproject ALTER COLUMN project_id SET DEFAULT nextval('public.researchproject_project_id_seq'::regclass);


--
-- Name: researchsupervision supervision_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.researchsupervision ALTER COLUMN supervision_id SET DEFAULT nextval('public.researchsupervision_supervision_id_seq'::regclass);


--
-- Name: resource resource_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource ALTER COLUMN resource_id SET DEFAULT nextval('public.resource_resource_id_seq'::regclass);


--
-- Name: student person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student ALTER COLUMN person_id SET DEFAULT nextval('public.person_person_id_seq'::regclass);


--
-- Data for Name: academicevent; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.academicevent (event_id, event_name, event_date, location, organizer_lecturer_id) FROM stdin;
1	Database Workshop	2025-05-01	Hall A	1
2	IS Seminar	2025-05-02	Hall B	2
3	Accounting Conference	2025-05-03	Hall C	3
4	Marketing Expo	2025-05-04	Hall D	4
5	Engineering Day	2025-05-05	Hall E	5
6	Power Summit	2025-05-06	Hall F	6
7	Biology Forum	2025-05-07	Hall G	7
8	Chemistry Fair	2025-05-08	Hall H	8
9	Health Symposium	2025-05-09	Hall I	9
10	Economics Forum	2025-05-10	Hall J	10
\.


--
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attendance (attendance_id, student_id, course_id, attendance_date, status) FROM stdin;
1	1	1	2025-03-01	Present
2	2	1	2025-03-01	Present
3	3	2	2025-03-01	Absent
4	4	3	2025-03-02	Present
5	5	4	2025-03-02	Present
6	6	5	2025-03-03	Absent
7	7	6	2025-03-03	Present
8	8	7	2025-03-04	Present
9	9	8	2025-03-04	Present
10	10	10	2025-03-05	Present
\.


--
-- Data for Name: classroom; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.classroom (classroom_id, room_name, capacity) FROM stdin;
1	A101	50
2	A102	50
3	A103	60
4	A104	60
5	A105	70
6	B201	50
7	B202	50
8	B203	60
9	B204	60
10	B205	80
\.


--
-- Data for Name: course; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course (course_id, course_code, course_name, credits, department_id) FROM stdin;
1	CS101	Database Systems	3	1
2	CS102	Java Programming	4	1
3	IS201	Business Information Systems	3	2
4	ACC101	Financial Accounting	3	3
5	MKT101	Marketing Principles	3	4
6	CE101	Engineering Drawing	4	5
7	EE101	Circuit Analysis	4	6
8	BIO101	General Biology	3	7
9	CHE101	Organic Chemistry	3	8
10	ECO101	Microeconomics	3	10
\.


--
-- Data for Name: courseassignment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.courseassignment (assignment_id, lecturer_id, course_id, semester, academic_year) FROM stdin;
1	1	1	Semester 1	2025-2026
2	2	2	Semester 1	2025-2026
3	3	3	Semester 1	2025-2026
4	4	4	Semester 1	2025-2026
5	5	5	Semester 1	2025-2026
6	6	6	Semester 1	2025-2026
7	7	7	Semester 1	2025-2026
8	8	8	Semester 1	2025-2026
9	9	9	Semester 1	2025-2026
10	10	10	Semester 1	2025-2026
\.


--
-- Data for Name: courseschedule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.courseschedule (schedule_id, course_id, classroom_id, schedule_date, start_time, end_time) FROM stdin;
1	1	1	2025-03-01	08:00:00	10:00:00
2	2	2	2025-03-01	10:00:00	12:00:00
3	3	3	2025-03-02	08:00:00	10:00:00
4	4	4	2025-03-02	10:00:00	12:00:00
5	5	5	2025-03-03	08:00:00	10:00:00
6	6	6	2025-03-03	10:00:00	12:00:00
7	7	7	2025-03-04	08:00:00	10:00:00
8	8	8	2025-03-04	10:00:00	12:00:00
9	9	9	2025-03-05	08:00:00	10:00:00
10	10	10	2025-03-05	10:00:00	12:00:00
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department (department_id, department_name, faculty_id) FROM stdin;
1	Software Engineering	1
2	Information Systems	1
3	Accounting	2
4	Marketing	2
5	Civil Engineering	5
6	Electrical Engineering	5
7	Biology	6
8	Chemistry	6
9	Nursing	8
10	Economics	10
\.


--
-- Data for Name: enrollment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enrollment (enrollment_id, student_id, course_id, enrollment_date) FROM stdin;
1	1	1	2025-02-01
2	2	1	2025-02-01
3	3	2	2025-02-01
4	4	3	2025-02-01
5	5	4	2025-02-01
6	6	5	2025-02-01
7	7	6	2025-02-01
8	8	7	2025-02-01
9	9	8	2025-02-01
10	10	10	2025-02-01
\.


--
-- Data for Name: eventparticipation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.eventparticipation (participation_id, event_id, student_id) FROM stdin;
1	1	1
2	2	2
3	3	3
4	4	4
5	5	5
6	6	6
7	7	7
8	8	8
9	9	9
10	10	10
\.


--
-- Data for Name: faculty; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.faculty (faculty_id, faculty_name) FROM stdin;
1	Computing
2	Business
3	Education
4	Law
5	Engineering
6	Science
7	Agriculture
8	Health Sciences
9	Arts
10	Economics
\.


--
-- Data for Name: laboratory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.laboratory (lab_id, lab_name, capacity) FROM stdin;
1	Computer Lab 1	40
2	Computer Lab 2	40
3	Network Lab	30
4	Chemistry Lab	25
5	Biology Lab	25
6	Physics Lab	25
7	Electronics Lab	20
8	Nursing Lab	20
9	Research Lab	15
10	Innovation Lab	30
\.


--
-- Data for Name: laboratoryallocation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.laboratoryallocation (allocation_id, lab_id, course_id, allocation_date) FROM stdin;
1	1	1	2025-04-01
2	2	2	2025-04-01
3	3	3	2025-04-01
4	4	4	2025-04-01
5	5	5	2025-04-01
6	6	6	2025-04-01
7	7	7	2025-04-01
8	8	8	2025-04-01
9	9	9	2025-04-01
10	10	10	2025-04-01
\.


--
-- Data for Name: lecturer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lecturer (person_id, first_name, last_name, address, contact, phone_numbers, employee_number, department_id, specialization) FROM stdin;
11	Robert	King	\N	\N	{0790000001}	EMP001	1	Databases
12	Sarah	Lee	\N	\N	{0790000002}	EMP002	2	Information Systems
13	Michael	Jones	\N	\N	{0790000003}	EMP003	3	Accounting
14	Emma	White	\N	\N	{0790000004}	EMP004	4	Marketing
15	James	Taylor	\N	\N	{0790000005}	EMP005	5	Structures
16	Linda	Green	\N	\N	{0790000006}	EMP006	6	Power Systems
17	Daniel	Black	\N	\N	{0790000007}	EMP007	7	Genetics
18	Sophia	Clark	\N	\N	{0790000008}	EMP008	8	Organic Chemistry
19	Chris	Hall	\N	\N	{0790000009}	EMP009	9	Clinical Nursing
20	Olivia	Scott	\N	\N	{0790000010}	EMP010	10	Macroeconomics
\.


--
-- Data for Name: person; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.person (person_id, first_name, last_name, address, contact, phone_numbers) FROM stdin;
\.


--
-- Data for Name: researchproject; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.researchproject (project_id, project_title, metadata, lecturer_id, start_date, end_date) FROM stdin;
1	AI in Education	{"budget": 1000}	1	2025-01-01	2025-12-31
2	Smart Campus	{"budget": 1500}	2	2025-01-01	2025-12-31
3	Modern Accounting	{"budget": 800}	3	2025-01-01	2025-12-31
4	Digital Marketing	{"budget": 900}	4	2025-01-01	2025-12-31
5	Bridge Design	{"budget": 2000}	5	2025-01-01	2025-12-31
6	Power Systems	{"budget": 1800}	6	2025-01-01	2025-12-31
7	Genetics Study	{"budget": 1200}	7	2025-01-01	2025-12-31
8	Organic Materials	{"budget": 1100}	8	2025-01-01	2025-12-31
9	Healthcare Systems	{"budget": 1700}	9	2025-01-01	2025-12-31
10	Economic Growth	{"budget": 1300}	10	2025-01-01	2025-12-31
\.


--
-- Data for Name: researchsupervision; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.researchsupervision (supervision_id, project_id, student_id, lecturer_id) FROM stdin;
1	1	1	1
2	2	2	2
3	3	3	3
4	4	4	4
5	5	5	5
6	6	6	6
7	7	7	7
8	8	8	8
9	9	9	9
10	10	10	10
\.


--
-- Data for Name: resource; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.resource (resource_id, resource_name, resource_type, department_id) FROM stdin;
1	Projector 1	Projector	1
2	Projector 2	Projector	2
3	Desktop PC	Computer	1
4	Printer	Printer	3
5	Scanner	Scanner	4
6	Server	Server	1
7	Router	Network Device	2
8	Microscope	Equipment	7
9	Lab Kit	Equipment	8
10	Medical Kit	Equipment	9
\.


--
-- Data for Name: student; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student (person_id, first_name, last_name, address, contact, phone_numbers, student_number, department_id, registration_date) FROM stdin;
1	John	Doe	\N	\N	{0781111111}	ST001	1	2025-01-10
2	Alice	Smith	\N	\N	{0781111112}	ST002	1	2025-01-10
3	Peter	Brown	\N	\N	{0781111113}	ST003	2	2025-01-10
4	Grace	Mugisha	\N	\N	{0781111114}	ST004	2	2025-01-10
5	David	Uwase	\N	\N	{0781111115}	ST005	3	2025-01-10
6	Jane	Mukamana	\N	\N	{0781111116}	ST006	4	2025-01-10
7	Eric	Niyonsaba	\N	\N	{0781111117}	ST007	5	2025-01-10
8	Diane	Uwera	\N	\N	{0781111118}	ST008	6	2025-01-10
9	Samuel	Habimana	\N	\N	{0781111119}	ST009	7	2025-01-10
10	Claudine	Ingabire	\N	\N	{0781111120}	ST010	8	2025-01-10
\.


--
-- Name: academicevent_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academicevent_event_id_seq', 10, true);


--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_attendance_id_seq', 10, true);


--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.classroom_classroom_id_seq', 10, true);


--
-- Name: course_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_course_id_seq', 10, true);


--
-- Name: courseassignment_assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.courseassignment_assignment_id_seq', 10, true);


--
-- Name: courseschedule_schedule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.courseschedule_schedule_id_seq', 10, true);


--
-- Name: department_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.department_department_id_seq', 10, true);


--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enrollment_enrollment_id_seq', 10, true);


--
-- Name: eventparticipation_participation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.eventparticipation_participation_id_seq', 10, true);


--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.faculty_faculty_id_seq', 10, true);


--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.laboratory_lab_id_seq', 10, true);


--
-- Name: laboratoryallocation_allocation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.laboratoryallocation_allocation_id_seq', 10, true);


--
-- Name: person_person_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.person_person_id_seq', 20, true);


--
-- Name: researchproject_project_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.researchproject_project_id_seq', 10, true);


--
-- Name: researchsupervision_supervision_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.researchsupervision_supervision_id_seq', 10, true);


--
-- Name: resource_resource_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.resource_resource_id_seq', 10, true);


--
-- Name: academicevent academicevent_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academicevent
    ADD CONSTRAINT academicevent_pkey PRIMARY KEY (event_id);


--
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (attendance_id);


--
-- Name: classroom classroom_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom
    ADD CONSTRAINT classroom_pkey PRIMARY KEY (classroom_id);


--
-- Name: course course_course_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_course_code_key UNIQUE (course_code);


--
-- Name: course course_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_pkey PRIMARY KEY (course_id);


--
-- Name: courseassignment courseassignment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courseassignment
    ADD CONSTRAINT courseassignment_pkey PRIMARY KEY (assignment_id);


--
-- Name: courseschedule courseschedule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courseschedule
    ADD CONSTRAINT courseschedule_pkey PRIMARY KEY (schedule_id);


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (department_id);


--
-- Name: enrollment enrollment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT enrollment_pkey PRIMARY KEY (enrollment_id);


--
-- Name: eventparticipation eventparticipation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventparticipation
    ADD CONSTRAINT eventparticipation_pkey PRIMARY KEY (participation_id);


--
-- Name: faculty faculty_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty
    ADD CONSTRAINT faculty_pkey PRIMARY KEY (faculty_id);


--
-- Name: laboratory laboratory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory
    ADD CONSTRAINT laboratory_pkey PRIMARY KEY (lab_id);


--
-- Name: laboratoryallocation laboratoryallocation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratoryallocation
    ADD CONSTRAINT laboratoryallocation_pkey PRIMARY KEY (allocation_id);


--
-- Name: lecturer lecturer_employee_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturer
    ADD CONSTRAINT lecturer_employee_number_key UNIQUE (employee_number);


--
-- Name: person person_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.person
    ADD CONSTRAINT person_pkey PRIMARY KEY (person_id);


--
-- Name: researchproject researchproject_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.researchproject
    ADD CONSTRAINT researchproject_pkey PRIMARY KEY (project_id);


--
-- Name: researchsupervision researchsupervision_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.researchsupervision
    ADD CONSTRAINT researchsupervision_pkey PRIMARY KEY (supervision_id);


--
-- Name: resource resource_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource
    ADD CONSTRAINT resource_pkey PRIMARY KEY (resource_id);


--
-- Name: student student_student_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student
    ADD CONSTRAINT student_student_number_key UNIQUE (student_number);


--
-- Name: attendance attendance_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: course course_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- Name: courseassignment courseassignment_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courseassignment
    ADD CONSTRAINT courseassignment_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: courseschedule courseschedule_classroom_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courseschedule
    ADD CONSTRAINT courseschedule_classroom_id_fkey FOREIGN KEY (classroom_id) REFERENCES public.classroom(classroom_id);


--
-- Name: courseschedule courseschedule_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courseschedule
    ADD CONSTRAINT courseschedule_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: department department_faculty_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_faculty_id_fkey FOREIGN KEY (faculty_id) REFERENCES public.faculty(faculty_id);


--
-- Name: enrollment enrollment_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT enrollment_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: eventparticipation eventparticipation_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventparticipation
    ADD CONSTRAINT eventparticipation_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.academicevent(event_id);


--
-- Name: laboratoryallocation laboratoryallocation_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratoryallocation
    ADD CONSTRAINT laboratoryallocation_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: laboratoryallocation laboratoryallocation_lab_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratoryallocation
    ADD CONSTRAINT laboratoryallocation_lab_id_fkey FOREIGN KEY (lab_id) REFERENCES public.laboratory(lab_id);


--
-- Name: lecturer lecturer_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturer
    ADD CONSTRAINT lecturer_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- Name: researchsupervision researchsupervision_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.researchsupervision
    ADD CONSTRAINT researchsupervision_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.researchproject(project_id);


--
-- Name: resource resource_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource
    ADD CONSTRAINT resource_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- Name: student student_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student
    ADD CONSTRAINT student_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- PostgreSQL database dump complete
--

\unrestrict f07Ijj1TTd7WnV7noZzyqNB7c3pMN1zt8VULg1gDTadqeT0M4uUBbORBslqCLfS

