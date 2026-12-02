BEGIN;
CREATE TABLE IF NOT EXISTS public.rol
(
idrol serial NOT NULL,
nombrerol character varying(30) NOT NULL,
CONSTRAINT rol_pkey PRIMARY KEY (idrol)
);
CREATE TABLE IF NOT EXISTS public.centro
(
idcentro serial NOT NULL,
nombrecentro character varying(100) NOT NULL,
CONSTRAINT centro_pkey PRIMARY KEY (idcentro)
);
CREATE TABLE IF NOT EXISTS public.licenciatura
(
idlicenciatura serial NOT NULL,
nombrelicenciatura character varying(100) NOT NULL,
CONSTRAINT licenciatura_pkey PRIMARY KEY (idlicenciatura)
);
CREATE TABLE IF NOT EXISTS public.departamento
(
iddepartamento serial NOT NULL,
nombredepartamento character varying(100) NOT NULL,
CONSTRAINT departamento_pkey PRIMARY KEY (iddepartamento)
);
CREATE TABLE IF NOT EXISTS public.usuario

(
idcodigo character varying(20) NOT NULL,
nombre character varying(50) NOT NULL,
apellidopaterno character varying(50) NOT NULL,
apellidomaterno character varying(50) NOT NULL,
idrol integer NOT NULL,
idcentro integer NOT NULL,
CONSTRAINT usuario_pkey PRIMARY KEY (idcodigo)
);
CREATE TABLE IF NOT EXISTS public.alumno
(
idcodigo character varying(20) NOT NULL,
semestre integer NOT NULL,
idlicenciatura integer NOT NULL,
CONSTRAINT alumno_pkey PRIMARY KEY (idcodigo),
CONSTRAINT chk_alumno_semestre CHECK (semestre > 0)
);
CREATE TABLE IF NOT EXISTS public.profesor
(
idcodigo character varying(20) NOT NULL,
idlicenciatura integer NOT NULL,
iddepartamento integer NOT NULL,
CONSTRAINT profesor_pkey PRIMARY KEY (idcodigo)
);
CREATE TABLE IF NOT EXISTS public.comunidad
(
idcomunidad serial NOT NULL,
nombrecomunidad character varying(100) NOT NULL,
descripcion text,
fechacreacion date NOT NULL DEFAULT CURRENT_DATE,
idcodigo character varying(20) NOT NULL,
CONSTRAINT comunidad_pkey PRIMARY KEY (idcomunidad),
CONSTRAINT comunidad_nombrecomunidad_key UNIQUE (nombrecomunidad)
);

CREATE TABLE IF NOT EXISTS public.categoria
(
idcategoria serial NOT NULL,
categoria character varying(50) NOT NULL,
CONSTRAINT categoria_pkey PRIMARY KEY (idcategoria)
);
CREATE TABLE IF NOT EXISTS public.categoriacomunidad
(
idcomunidad integer NOT NULL,
idcategoria integer NOT NULL,
CONSTRAINT categoriacomunidad_pkey PRIMARY KEY (idcomunidad, idcategoria)
);
CREATE TABLE IF NOT EXISTS public.publicacion
(
idpublicacion serial NOT NULL,
idcomunidad integer NOT NULL,
idcodigo character varying(20) NOT NULL,
titulo character varying(150) NOT NULL,
descripcion text,
fechapublicacion timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT publicacion_pkey PRIMARY KEY (idpublicacion)
);
CREATE TABLE IF NOT EXISTS public.comentario
(
idcomentario serial NOT NULL,
contenido text NOT NULL,
fechapublicacion timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
idpublicacion integer NOT NULL,
idcodigo character varying(20) NOT NULL,
CONSTRAINT comentario_pkey PRIMARY KEY (idcomentario)
);
CREATE TABLE IF NOT EXISTS public.fuente

(
idfuente serial NOT NULL,
titulo character varying(150) NOT NULL,
fechapublicacion date,
autor character varying(100),
link character varying(255) NOT NULL,
descripcion text,
CONSTRAINT fuente_pkey PRIMARY KEY (idfuente)
);
CREATE TABLE IF NOT EXISTS public.repositorios
(
idrepositorio serial NOT NULL,
nombre character varying(100) NOT NULL,
fechacreacion date NOT NULL DEFAULT CURRENT_DATE,
esprivado boolean NOT NULL DEFAULT FALSE,
idcodigo character varying(20) NOT NULL,
CONSTRAINT repositorios_pkey PRIMARY KEY (idrepositorio)
);
CREATE TABLE IF NOT EXISTS public.repositoriocontenido
(
idRepContenido serial NOT NULL,
idrepositorio integer NOT NULL,
idfuente integer,
idpublicacion integer,
CONSTRAINT repositoriocontenido_pkey PRIMARY KEY (idRepContenido)
);
CREATE TABLE IF NOT EXISTS public.guardado
(
idguardado serial NOT NULL,
fechaguardado timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
idcodigo character varying(20) NOT NULL,
idpublicacion integer,
idfuente integer,
idrepositorio integer,

CONSTRAINT guardado_pkey PRIMARY KEY (idguardado)
);
-- ===================== FOREIGN KEYS =====================
ALTER TABLE public.usuario
ADD CONSTRAINT usuario_idrol_fkey FOREIGN KEY (idrol)
REFERENCES public.rol (idrol) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.usuario
ADD CONSTRAINT usuario_idcentro_fkey FOREIGN KEY (idcentro)
REFERENCES public.centro (idcentro) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.alumno
ADD CONSTRAINT alumno_idcodigo_fkey FOREIGN KEY (idcodigo)
REFERENCES public.usuario (idcodigo) ON UPDATE NO ACTION ON DELETE CASCADE;
ALTER TABLE public.alumno
ADD CONSTRAINT alumno_idlicenciatura_fkey FOREIGN KEY (idlicenciatura)
REFERENCES public.licenciatura (idlicenciatura) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.profesor
ADD CONSTRAINT profesor_idcodigo_fkey FOREIGN KEY (idcodigo)
REFERENCES public.usuario (idcodigo) ON UPDATE NO ACTION ON DELETE CASCADE;
ALTER TABLE public.profesor
ADD CONSTRAINT profesor_idlicenciatura_fkey FOREIGN KEY (idlicenciatura)
REFERENCES public.licenciatura (idlicenciatura) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.profesor
ADD CONSTRAINT profesor_iddepartamento_fkey FOREIGN KEY (iddepartamento)
REFERENCES public.departamento (iddepartamento) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.comunidad
ADD CONSTRAINT comunidad_idcodigo_fkey FOREIGN KEY (idcodigo)
REFERENCES public.usuario (idcodigo) ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE public.categoriacomunidad
ADD CONSTRAINT categoriacomunidad_idcomunidad_fkey FOREIGN KEY (idcomunidad)
REFERENCES public.comunidad (idcomunidad) ON UPDATE NO ACTION ON DELETE CASCADE;
ALTER TABLE public.categoriacomunidad
ADD CONSTRAINT categoriacomunidad_idcategoria_fkey FOREIGN KEY (idcategoria)
REFERENCES public.categoria (idcategoria) ON UPDATE NO ACTION ON DELETE CASCADE;
ALTER TABLE public.publicacion
ADD CONSTRAINT publicacion_idcomunidad_fkey FOREIGN KEY (idcomunidad)
REFERENCES public.comunidad (idcomunidad) ON UPDATE NO ACTION ON DELETE NO ACTION;
CREATE INDEX IF NOT EXISTS idx_publicacion_comunidad ON public.publicacion (idcomunidad);
ALTER TABLE public.publicacion
ADD CONSTRAINT publicacion_idcodigo_fkey FOREIGN KEY (idcodigo)
REFERENCES public.usuario (idcodigo) ON UPDATE NO ACTION ON DELETE NO ACTION;
CREATE INDEX IF NOT EXISTS idx_publicacion_usuario ON public.publicacion (idcodigo);
ALTER TABLE public.comentario
ADD CONSTRAINT comentario_idpublicacion_fkey FOREIGN KEY (idpublicacion)
REFERENCES public.publicacion (idpublicacion) ON UPDATE NO ACTION ON DELETE CASCADE;
CREATE INDEX IF NOT EXISTS idx_comentario_publicacion ON public.comentario (idpublicacion);
ALTER TABLE public.comentario
ADD CONSTRAINT comentario_idcodigo_fkey FOREIGN KEY (idcodigo)
REFERENCES public.usuario (idcodigo) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.repositorios
ADD CONSTRAINT repositorios_idcodigo_fkey FOREIGN KEY (idcodigo)
REFERENCES public.usuario (idcodigo) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.repositoriocontenido
ADD CONSTRAINT repositoriocontenido_idrepositorio_fkey FOREIGN KEY (idrepositorio)
REFERENCES public.repositorios (idrepositorio) ON UPDATE NO ACTION ON DELETE CASCADE;
ALTER TABLE public.repositoriocontenido
ADD CONSTRAINT repositoriocontenido_idfuente_fkey FOREIGN KEY (idfuente)

REFERENCES public.fuente (idfuente) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.repositoriocontenido
ADD CONSTRAINT repositoriocontenido_idpublicacion_fkey FOREIGN KEY (idpublicacion)
REFERENCES public.publicacion (idpublicacion) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.guardado
ADD CONSTRAINT guardado_idcodigo_fkey FOREIGN KEY (idcodigo)
REFERENCES public.usuario (idcodigo) ON UPDATE NO ACTION ON DELETE NO ACTION;
CREATE INDEX IF NOT EXISTS idx_guardado_usuario ON public.guardado (idcodigo);
ALTER TABLE public.guardado
ADD CONSTRAINT guardado_idpublicacion_fkey FOREIGN KEY (idpublicacion)
REFERENCES public.publicacion (idpublicacion) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.guardado
ADD CONSTRAINT guardado_idfuente_fkey FOREIGN KEY (idfuente)
REFERENCES public.fuente (idfuente) ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE public.guardado
ADD CONSTRAINT guardado_idrepositorio_fkey FOREIGN KEY (idrepositorio)
REFERENCES public.repositorios (idrepositorio) ON UPDATE NO ACTION ON DELETE NO ACTION;

COMMIT;