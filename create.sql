create table lugar_geografico(
    id_lugar numeric(4) constraint pk_lugar_geografico primary key,
    nombre varchar(40) not null,
    tipo varchar(10) constraint chk_tipo_lugar check(tipo in('País','Ciudad')),
    nacionalidad varchar(40),
    continente varchar(40),
    id_padre_lugar numeric(4),
    constraint fk_lugar foreign key (id_padre_lugar) references lugar_geografico(id_lugar),
    constraint chk_pais check((tipo='País' and nacionalidad is not null and continente is not null) or (tipo = 'Ciudad'))
);
--------
create table puerto(
    id_puerto numeric(4) constraint pk_puerto primary key,
    nombre_puerto varchar(40) not null,
    fk_lugar_ciudad numeric(4) not null,
    constraint fk_lugar_puerto foreign key(fk_lugar_ciudad) references lugar_geografico(id_lugar)
);
---
create table crucero (
    id_crucero numeric (4) constraint pk_crucero primary key,
    nombre_crucero varchar(40) not null,
    duracion_dias_crucero numeric(5) not null,
    fk_crucero_puerto numeric(4) not null,
    constraint fk_crucero_puerto foreign key(fk_crucero_puerto) references puerto(id_puerto)
);
--------
create table parada_crucero(
    id_parada_crucero numeric(4) not null,
    pfk_puerto numeric(4) not null,
    pfk_crucero numeric(4) not null,
    orden_parada numeric(2) not null,
    total_horas_parada numeric(5) not null,
    constraint fk_crucero_parada foreign key (pfk_crucero) references crucero(id_crucero),
    constraint fk_puerto_parada foreign key (pfk_puerto) references puerto(id_puerto),
    constraint pk_parada_crucero primary key (id_parada_crucero,pfk_crucero,pfk_puerto)
);
--------
create table barco(
    id_barco numeric(4) constraint pk_barco primary key,
    nombre_barco varchar(40) not null,
    capacidad_barco numeric(5) not null,
    tonelaje_barco numeric(10,2) not null,
    fecha_inaguracion date not null,
    fk_lugar_barco numeric(4) not null,
    fk_crucero_barco numeric(4) not null,
    constraint fk_lugar_barco foreign key (fk_lugar_barco) references lugar_geografico(id_lugar),
    constraint fk_crucero_barco foreign key (fk_crucero_barco) references crucero(id_crucero)
);
--------
create table clase_tipo_camarote(
    id_clase numeric(4) constraint pk_clase primary key,
    tipo_clase varchar(1) constraint chk_tipo_clase check (tipo_clase in ('A','B','C')),
    precio_clase numeric(10) not null,
    capacidad_clase numeric(5) not null,
    cubierta_clase varchar(30) not null,
    ventana_clase varchar(2) constraint chk_ventana_clase check (ventana_clase in ('Si','No'))
);
-----
create table camarote(
    id_camarote numeric(4) not null,
    pfk_barco_camarote numeric(4) not null,
    fk_clase_camarote numeric(4) not null,
    descripcion varchar(100) null,
    constraint fk_barco_camarote foreign key (pfk_barco_camarote) references barco(id_barco),
    constraint fk_clase_camarote foreign key (fk_clase_camarote) references clase_tipo_camarote(id_clase),
    constraint pfk_camarote primary key (id_camarote, pfk_barco_camarote)
);
---
create table salidas_fecha(
    fecha_salida date not null,
    pfk_barco_salida numeric(4) not null,
    constraint fk_barco_salida foreign key (pfk_barco_salida) references barco(id_barco),
    constraint pk_salidas_fecha primary key (fecha_salida,pfk_barco_salida)
);

create table reserva(
    numero_reserva numeric(4) constraint pk_reserva primary key,
    fecha_reserva date not null,
    monto_total numeric(6,2) not null,
    fk_camarote_reserva numeric(4) not null,
    fk_camarote_barco_reserva numeric (4) not null,
    fk_salidas_reserva date not null,
    fk_salida_barco numeric(4) not null,
    constraint fk_camarote_reserva foreign key (fk_camarote_reserva, fk_camarote_barco_reserva) references camarote(id_camarote,pfk_barco_camarote),
    constraint fk_salidas_fecha foreign key (fk_salidas_reserva,fk_salida_barco) references salidas_fecha(fecha_salida, pfk_barco_salida),
    constraint chk_reserva_barco check(fk_camarote_barco_reserva=fk_salida_barco)
);

create table pasajero(
    n_registro_pasajero numeric(4) constraint pk_pasajero primary key,
    documento_identidad varchar(30) not null,
    nombre_pasajero varchar(40) not null,
    apellido_pasajero varchar(40) not null,
    fecha_nacimiento date not null,
    estado_civil varchar(50) not null,
    direccion varchar(200) not null,
    fk_lg_pasajero numeric(4) not null,
    constraint fk_ciudad_residencia foreign key (fk_lg_pasajero) references lugar_geografico(id_lugar)
);

create table det_pasajero(
    id_det_pasajero numeric(4) not null,
    pfk_reserva_det numeric(4) not null,
    pfk_pasajero numeric(4) not null,
    constraint fk_reserva_det foreign key (pfk_reserva_det) references reserva(numero_reserva),
    constraint fk_pasajero_det foreign key (pfk_pasajero) references pasajero(n_registro_pasajero)
);

create table  lg_pasajero(
    numero_pasaporte numeric(4) not null,
    pfk_pasajero numeric(4) not null,
    pfk_lugar_geografico numeric(4) not null,
    constraint pfk_pasajero foreign key (pfk_pasajero) references pasajero(n_registro_pasajero),
    constraint pfk_lugar_geografico foreign key (pfk_lugar_geografico) references lugar_geografico(id_lugar),
    constraint pk_lg_pasajero  primary key (numero_pasaporte,pfk_pasajero,pfk_lugar_geografico) 
);
