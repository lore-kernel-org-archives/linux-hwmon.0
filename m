Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901143;
	b=GVbWaaJ5Pfu4CE6Cig+M+eXNErRxUbKoPRZTb8BC3UvK+N1tamt41xq4pJr1R2wuymyY
	 JU9QWvdt4CcaBvoQhaXpDd7kvxFLIUm/iNdcpSvscar77eSQWaGF2S9Dq5tqY6vJCqGqm
	 k1PUEWR5pGwmTwmoeOSeUyw6fUyr3t098GO7NbBpN+Yq8VG7QC2YGtaIAakz0gqLcSKm3
	 39Sw/01bl4gDv5EYn0FrIZ6BTySq/+wR3+k8uF3jFd5T+g9mExZVlN1qV3NgP9U9VDmEF
	 TfsB3RMCJfYmfIjFd0hFAHsf7XSVg0M5lW/HTRBLe7gZPSQaErIdgBtdS6E7CRRMy9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
	b=vPxrtTZqQ7okc7mmw4k08T4aQ+gUs02G2858JCiMchSGRMLMsC39mFvdUyXWUg3rV02j
	 zumPhqKcWuCt0DffUqSSPXH33yFt4qy/lwLTCU8dMLAcomqeaRRhfvciiO6QLAqPkqL1u
	 1iKF4/20yc2EctIPiHEL1HLM0XEeQ0dmPxDTgMhKiJoqwTFBpjWvazdWmoNXyfP+3sIu3
	 Etilz6lb7au/CEvd8sFgljfp1vIg+RNCSUQG2uP7Q1BCHfEqBwy+sJ4PXMiOzJ2fIylvB
	 SdWu4kWzvEbsb2tZqK8rVdWDnkZQohNl7t0GUYriyb3K7rc2X805P1LikkVwGlQvOEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoG+Dpqy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A818606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 11:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A818606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoG+Dpqy
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-54400327839so2169141cf.0
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 03:12:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901142; cv=none;
        d=google.com; s=arc-20260327;
        b=EQj/HQV2fBw+sEV/ArpJz3O/kuMWvfsMd0NSa9K6hPW29zPxZI/i312yJOIpR1vQdD
         FpfmL17xjlyaxjs2DDXZsQVPdlHaFZN+mchugbjHnYlB+p6eVqpXMo00R3dXwD3lZC44
         Q0b8qWW5NVMbtyn4Inz+mc/vLoi9eqm3JmP17RjX12U98ZyL0v7VFsfKdPu1J6uoK0Xs
         oxjj1u1A04KpLu5jhl+GWR9Y7eSPlPLCezEr9sXtrlKHlhRN+d8090NInC/CHpc+2lW5
         oFWy2DcFjO2jV0kAjALpcIChnuH5+PVP6fcREzZ5rmIYwad46SqP7oizNRb6p89v1jht
         64PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        fh=TlPfciICr0+4qJ1sbZtlqo5o+hB4tKknzVebq86GPn8=;
        b=CrXR0sBhhC9rJz0UwoN/0htqHtdX1f0Wi8s6rfdAhIJY+WUKPohhvHgpwb4Eabc/w9
         wPAUTMxNIASpE17T9V3f+TEJLgGw/QPKwXn/woTPPWcUtCFxS1s5uU4SrAq6OIERd6Vc
         ATnc4nq1fiBFjPjiM0EgXehrGnlcVj6FRdHMxmQN5qIRRCWpKMUSfC7AC91vmoCza0BC
         gt92uI6Ken5RSdJ0qv1DUCIabi/zwYd0DUEmxTvCp50NtAx6LeKoHO5kZlcotMb2NGPn
         trOQ3FKag0H4/Xzx8k+pGQp5MrAZIwPydUT+z+iyBghuarL9Sx+fIapzrkOzWVtvnh2h
         pqMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901142; x=1797505942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        b=zoG+DpqyEeH2ELKFMUsxmebdXlZ2VUMH0wJ+1XZmZhJiaqXjKNzjZqKsudVJ/UTInl
         y/w9wQWmONZvveJ6oXp7uVZBXrDX8M/QZSqM0PvFCOFrHqzZ9+UPoXRT2Y0Srns7/+Uj
         n0j15yCU1oHfcbbIo7Cj6kiRsqvEC3u2wRwwkzA7ypO9uZ8FI/LW5VzbX32fHiwIghSv
         he825ceOlQ2aca/scTl3NcQfVte7Do28360II6QmK32LJOZDJdptxr369JxJ8BNwg+Vj
         Fj6X2ZW7y88dhJUNrPzsrYcwZVWh7aexe1THoW/xo95iyQPesLDaZpRPuGxx52pG3Idm
         z1Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901142; x=1797505942;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        b=SjCI/5UzVaQEa1eM+g5Dl2ei4CMhpQ/YeGIZxY/Gm8TjmavOyuvi12LdEv6fUZTjmC
         wK2HhUH70iOm8Iqf1QH7bxzUZBhRuVx7wKDNkqzmUHAAdp5k8KxEbaUVlh07QzFWaKqV
         kDbwW46mDpCcFSC9gH3WWFTbMeczc+JEv+JiPNevcnCCt55jsP9MUhIWiQUu/I9z87w6
         CHlPWyR1AD6nyp6fOGBMC7PMJBI+4zYcOqNX5UGDzmVEkANinTm+ryLX5BfVPNIcfNOF
         sVe1LBMLsK8f134iczaSwQM96oy+udbYcAXJRIONTP+zDHBw5fnojVy59vuV5/X+TI+I
         b4gw==
X-Forwarded-Encrypted: i=1; AL+hErGOp1rJqCXEn98b15f3ONS6c8pW9RJR2tFSLabyzv5fWItw3fA3b9Z21eU5p6/Frjs9ZTUnYgzPN70MdQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XP8tKeQx1t/cpTAPOPFMpfhNF9dzaFOYv8Nb/o/WLVcV+AYEN
	T1NgyM7OxGSPLX2QR+hfmpn9scrh5GhIqzNOxCFX7RMUEDqazZsu/Z/QHyRZUDGclVw237g68+9
	3OxtkLfB/3/PU3WIRiYijh5m7Crd2zy8=
X-Gm-Gg: AZFdTZd0fY29zZZ23Q/S6Bkq09QfWxmjR3I9V0DSyTPN4zWlIGljUdIz9wnhv+3JFb3
	OkkwdmqVrc6wLEb6k+wIJsvaDbw9ltSUtEM0DNvn5iL2GWVDOE0L2kmzkqZnxxN3npxA71Qjbxa
	1/I8kUZExAiP50aTNc4MYjgWsXG2lgFcwsakkIdES4Vj7U9u7FYojD3tANgjQLLu1CSt9ydvxXm
	IVOPmb7ngZHlleAHsmsFLmPNokZqfapnKbHeaW47+74DRIWEHObuLlTjiZB0Ca7nON46+h6j9UD
	aNSFPt/ly3iu6jv6G0wr/ToRRy/VJXZpPkgkHYu/+/wQGLM3bWTLEuzSx3nges962qUjpG4kLWs
	XHaF0Qu+/8SY5obD8RQkW1VQz5v0kVKFT9tuUZ7Gk2VYGmkJOZ/ptI016qC8=
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id
 d75a77b69052e-55e7d98e219mr86469271cf.2.1796901142043; Thu, 10 Dec 2026
 03:12:22 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com> <axkeGUesWDN0TMXc@pluto>
In-Reply-To: <axkeGUesWDN0TMXc@pluto>
From: James B <jbuck2005@gmail.com>
Date: Thu, 10 Dec 2026 06:12:10 -0500
X-Gm-Features: Aa3M54q1jpxP2dECbxznkNA3uplTSoGwQOb7ty2NcN6yEZSXqRIhfLmntKHlMwU
Message-ID: <CAP_1ESepMWvu=JzXmC-tG49X7e_nmyrT_wBm8SDv0tYT2ZGB7A@mail.gmail.com>
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing SENSOR_CONFIG_SET
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(resent as plain-test for archive)

Hi Cristian,

On Wed, Dec 09, 2026 at 04:23 AM, Cristian Marussi wrote:
> ...BUT if the protocol version is newer, since ths command is MANDATORY,
> 'leaving out' this command is not an option for the FW, i.e. the FW is
> out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
> and this should be flagged and not simply workarounded silently, because
> in this way you potentially hide a FW problem.

Agreed, thanks for explaining.

> IOW while this fix certainly works, I think is the wrong one: you should
> return -EOPNOTSUPP based on the detected FW version, NOT by checking
> PROTOCOL_MESSAGE_ATTRIBUTES.
>
> If by any chance then someone reports that their FW is indeed failing
> anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
> is not your case as of now right ?

Right. The firmware on my board (CIX Sky1, Orange Pi 6) reports version
1.0 of the sensor protocol, so a version check covers it. I have no
firmware that claims 2.0 or later without the command.

> ... this is the wrong Fixes tag since it refers to the SCMI HWON driver, =
not to
> the SCMI Sensor protocol that you are patching here.

v2 uses 7b83c5f41088 ("firmware: arm_scmi: Add SCMI v3.0 sensor
configuration support").

> Not sure that this is needed, the error is self-explaining and all of
> these ops usually can fail.

Dropped in v2.

I will send v2 of this patch on its own, since Guenter has already
applied 2/2.

Thanks,
James

On Wed, Dec 9, 2026 at 4:23=E2=80=AFAM Cristian Marussi
<cristian.marussi@arm.com> wrote:
>
> On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck via B4 Relay wrote:
> > From: James Buck <jbuck2005+linux@gmail.com>
> >
> > SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
>
> Hi,
>
> > protocol. Platforms that implement an older version of the protocol,
> > or leave the command out, still get the request from
> > scmi_sensor_config_set() and fail it with whatever error their
> > firmware picks. Callers cannot tell that apart from a real failure to
> > configure a sensor.
>
> Indeed nobody checked if the command was supported on all version when
> this behavior was introduced, thanks, good catch...
>
> ...BUT if the protocol version is newer, since ths command is MANDATORY,
> 'leaving out' this command is not an option for the FW, i.e. the FW is
> out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
> and this should be flagged and not simply workarounded silently, because
> in this way you potentially hide a FW problem.
>
> >
> > That matters since scmi-hwmon started to enable every sensor with
> > SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> > such a platform it now drops all of them.
> >
> > Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> > implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> > scmi_sensor_config_set() without sending anything when it does not.
>
> IOW while this fix certainly works, I think is the wrong one: you should
> return -EOPNOTSUPP based on the detected FW version, NOT by checking
> PROTOCOL_MESSAGE_ATTRIBUTES.
>
> If by any chance then someone reports that their FW is indeed failing
> anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
> is not your case as of now right ?
>
> >
> > Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can b=
e read")
>
> ... this is the wrong Fixes tag since it refers to the SCMI HWON driver, =
not to
> the SCMI Sensor protocol that you are patching here.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
> > ---
> >  drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
> >  include/linux/scmi_protocol.h       |  3 ++-
> >  2 files changed, 14 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm=
_scmi/sensors.c
> > index 8cc78393c..6ff377e35 100644
> > --- a/drivers/firmware/arm_scmi/sensors.c
> > +++ b/drivers/firmware/arm_scmi/sensors.c
> > @@ -216,6 +216,7 @@ struct scmi_sensor_update_notify_payld {
> >  struct sensors_info {
> >       bool notify_trip_point_cmd;
> >       bool notify_continuos_update_cmd;
> > +     bool config_set_cmd;
> >       int num_sensors;
> >       int max_requests;
> >       u64 reg_addr;
> > @@ -809,6 +810,9 @@ static int scmi_sensor_config_set(const struct scmi=
_protocol_handle *ph,
> >       if (sensor_id >=3D si->num_sensors)
> >               return -EINVAL;
> >
> > +     if (!si->config_set_cmd)
> > +             return -EOPNOTSUPP;
> > +
>
> Use ph->version as said above to return
>
> >       ret =3D ph->xops->xfer_get_init(ph, SENSOR_CONFIG_SET,
> >                                     sizeof(*msg), 0, &t);
> >       if (ret)
> > @@ -1164,6 +1168,14 @@ static int scmi_sensors_protocol_init(const stru=
ct scmi_protocol_handle *ph)
> >       ret =3D scmi_sensor_attributes_get(ph, sinfo);
> >       if (ret)
> >               return ret;
> > +
> > +     /*
> > +      * SENSOR_CONFIG_SET only exists from version 2.0 of the protocol=
,
> > +      * so ask the platform whether it implements it.
> > +      */
> > +     sinfo->config_set_cmd =3D
> > +             !ph->hops->protocol_msg_check(ph, SENSOR_CONFIG_SET, NULL=
);
> > +
>
> ...so this is not needed.
>
> >       sinfo->sensors =3D devm_kzalloc_objs(ph->dev, *sinfo->sensors,
> >                                          sinfo->num_sensors);
> >       if (!sinfo->sensors)
> > diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protoco=
l.h
> > index 3f7cc35eb..c64803863 100644
> > --- a/include/linux/scmi_protocol.h
> > +++ b/include/linux/scmi_protocol.h
> > @@ -510,7 +510,8 @@ enum scmi_sensor_class {
> >   *                        supports it and if the @reading array size o=
f
> >   *                        @count entry equals the sensor num_axis
> >   * @config_get: Get sensor current configuration
> > - * @config_set: Set sensor current configuration
> > + * @config_set: Set sensor current configuration; returns -EOPNOTSUPP =
if the
> > + *           platform does not implement SENSOR_CONFIG_SET
>
> Not sure that this is needed, the error is self-explaining and all of
> these ops usually can fail.
>
> Thanks,
> Cristian
>
