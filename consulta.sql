select c.nombre_crucero, b.nombre_barco, sf.fecha_salida, cla.tipo_clase , COUNT(DISTINCT (r.fk_camarote_reserva, r.fk_camarote_barco_reserva)) AS total_camarotes_con_reserva
from crucero c, barco b, salidas_fecha sf, camarote ca,reserva r, clase_tipo_camarote cla
where sf.fecha_salida>'2026-01-01'
and
c.id_crucero=b.fk_crucero_barco 
and
b.id_barco=sf.pfk_barco_salida
and
b.id_barco=ca.pfk_barco_camarote
and
cla.id_clase=ca.fk_clase_camarote
and
ca.id_camarote=r.fk_camarote_reserva
and
ca.pfk_barco_camarote = r.fk_camarote_barco_reserva
and 
r.fk_salidas_reserva = sf.fecha_salida
and 
r.fk_salida_barco    = sf.pfk_barco_salida
group by c.nombre_crucero, b.nombre_barco, sf.fecha_salida, cla.tipo_clase
order by fecha_salida;


create or replace function calculo_descuento (d_numero_reserva in reserva.numero_reserva%type)
returns text AS $$
declare	
	--Parametros
	descuento_anticipado CONSTANT NUMERIC  := 0.30;
	descuento_temporada CONSTANT NUMERIC  := 0.20;
	mes_inicio_temp CONSTANT NUMERIC  := 2;
	mes_fin_temp CONSTANT NUMERIC  := 6;

	--Variables
	fecha_de_reserva reserva.fecha_reserva%TYPE;
	fecha_de_salida  salidas_fecha.fecha_salida%TYPE;
	des_monto_total  reserva.monto_total%TYPE;
    continente_formato lugar_geografico.continente%TYPE;
	var_anticipado NUMERIC  := 0;
	var_temporada NUMERIC  := 0;
	var_total NUMERIC  := 0;
	var_descuento_total NUMERIC  := 0;
	var_monto_neto NUMERIC:=0;

begin 

	select r.fecha_reserva , sf.fecha_salida , r.monto_total,  lg.continente
	into fecha_de_reserva , fecha_de_salida, des_monto_total, continente_formato
	from salidas_fecha sf, reserva r, det_pasajero dp, pasajero p, lg_pasajero lgp, lugar_geografico lg
	where
	r.numero_reserva=d_numero_reserva 
	and
	r.fk_salidas_reserva=sf.fecha_salida
	and
	sf.pfk_barco_salida=r.fk_salida_barco
    and
    r.numero_reserva=dp.pfk_reserva_det
    and
    p.n_registro_pasajero=dp.pfk_pasajero
    and
    p.n_registro_pasajero=lgp.pfk_pasajero
    and
    lg.id_lugar=lgp.pfk_lugar_geografico
    ;
	

	if not found then
		raise exception 'No existe la reserva %', d_numero_reserva;
	end if;
	
--descuento de 30% por meses anticipadas
	if (fecha_de_salida-fecha_de_reserva)>60 then
		var_anticipado:=descuento_anticipado;
	end if;
	
--descuento de 20% por temporada
	if extract(month from fecha_de_salida) 
    between mes_inicio_temp  and mes_fin_temp then
        	var_temporada := descuento_temporada;
    end if;

	var_total:= var_temporada+ var_anticipado;

	var_descuento_total:= des_monto_total* var_total;

    var_monto_neto:= des_monto_total-var_descuento_total;

    if (continente_formato='Europa') then
	    return 'Monto total:  €' || des_monto_total ||' - Monto total (con descuento):  €'|| var_monto_neto || ' - Descuento aplicado: ' || (var_total * 100)::NUMERIC(6,0) || '%';
    else
    return 'Monto total: $' || des_monto_total || ' - Monto total (con descuento): $' || var_monto_neto || ' - Descuento aplicado: ' || (var_total * 100)::NUMERIC(6,0) || '%';
END IF;
end;
$$ language plpgsql;

SELECT calculo_descuento();