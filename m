Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349026;
	b=kKcQjRoh5nMjYkPltf8Wen/yjOKJG7TquNAWOlj4sR2GgXIVjYhtLsqS8HObM/zRHpoM
	 aqisjv/CXgYEdGlDr88kGU2K0DA7bFy+yEUiO4Y1lT9UFRV4Hisp44ptPAOi/OS3+ZsjJ
	 usMPx/ZyixlMfPdIuOEsIGl6FsK+BbNIqBTEyHsZi1gDOnJ5pq7TuLUdKqkIEDtdh5PmC
	 NXHSIc7duWF4gtq+1hPOJJ4QGlfcMtxgxkVYy1hp21jDOMwWl5WS+N/scJGWLDEa/gAKs
	 KMfmfyn0KPiUsG1Y2DbGE9p5lAwSWYpQEi8AGd3T2SXZmChFtXVmDsNnJ+uC2g56efg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349026;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=FekLLSxVHg/DsRI+I71NiSnQIeLdkGSJzTXYWVMYdQE=;
	b=YuOTEEzAUPKz+Lz1NN42jjCDO0xU8cs+hiPYdo2wZvhvCT3Eti8oV4a6r+ewZM4Dw4s9
	 4MYbUrH8b94d2uoal7yHVdlqkOgxv193/RHOEcFfGIXUvs6PghNMZZl04nGeXFif/09rd
	 rq232d2tr9Cskraf6RDOv8AS9t8TB93Bo0pgQ+pzjK8fFmu8xvxm10O68Eab6l2nEiosS
	 eIaxhd1VCRGewA9LJF1unCH36FyRPwWR4a4YwG6UzkqURwdyE5rCtxh13BwfNegX7yFnE
	 lKPCzCKnRd2/Jn/+aaVr8oH1H/CyMTCf4WHe16NmcGldSJP5ZsQyocku7QEqaTFBB/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=U1Kb4ynB;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC51606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=U1Kb4ynB
DKIM2-Signature:  i=1; m=1; t=1797349022;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:NvjteZoxjHyRbrWkOmdd820UdCRq
   qyHdRJjDGps8IAbQ5hXF9l0U6RLDTyqdN5x/xFhin/oYBctIFSfAYAbLBIcr46MmgpyxPaSzve/
   vnkeJPFHGWKEeP7HB92Dcm9aA0vGDdwnIyvs9WmfQ18uDpNdQ/oD1aevCQRdvPW6LZRWAk2D7Xr
   ORNpu5+OGZvLwD4YzcByH9j/5rGzpZmmlA0xBB5xq8/N2OYpjNwI78sl4B1iRgKYZIpoAstv778
   LqJLnuxV2d/bTa0DFFrijr4yBaugIF3Rblzj6pZe7q1AOZGqHBUDBUhNqleCmAGaUCXbEOyZv5J
   i7NHE/YYMiChtQ==;
Message-Instance:  m=1;
 h=sha256:
   Xju3XKf+ZL8A/ys1BiO9oWqUTmeupu1TVw1TxHPwMFE=:
   xfBnLguW2nWnpjEa3OaIfNyXEG+imcW+mocMuxsQrLw=,
  sha512:
   BR1jjyNi2gvfl8v4qE2py6cmbtz3yvFGmDG5US/zfFfpdmvTE0+M7/QIneIB8PUWhCjuOYBPA1MRyZnfAq5Jsw==:
   LyAf7WK2RLZIzPS86wYZ77r1+WioLg2vRYyVaRGMlgsYajbrBkDZ66YCVVcAQvRSDYOi+OdUrlBZ1b0s235O5g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797349022; x=1797953822; i=w_armin@gmx.de;
	bh=FekLLSxVHg/DsRI+I71NiSnQIeLdkGSJzTXYWVMYdQE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=U1Kb4ynBLh2ORp4GItv2p9wGdjH1wghFgrRD3Rrt/JyQg0tbnxOrJtO0xcTxugMm
	 MACA/J5k33w6LoOwxc2SQV3aGXYJp2xDia65yeoP20Z9rqr4t32OrBSKXBSnqqXqY
	 qH4cPZrRxLBnfnIdH942MPAlX+Tic8mjKbE0cug74Hx0DObW04WjvqD5Pkn+6ngc1
	 dELBJ+CtdCHDvRByZP1ZQXYpERrgTJbcfj9zGeWH1gvSuxgnb52dccsRnXINADh7l
	 ks6sAvaYqEUvgAlnHtqadmdCe1Gvqa0u+bf+2QZciCsqtlcf8AsPevfYHwjG8RWgn
	 /HDDrvs3fBugNYCkxQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MdNY2-1yCpKw0Nfs-00j27R; Tue, 15
 Dec 2026 16:37:02 +0100
Message-ID: <978f8c19-ec17-47a7-84dc-d44d48b442ba@gmx.de>
Date: Tue, 15 Dec 2026 16:37:00 +0100
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hwmon: (dell-smm) Add Dell OptiPlex Micro Plus 7010 to
 fan control whitelist
To: Paul Granger <paulgranger60@gmail.com>, Guenter Roeck
 <linux@roeck-us.net>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>
Cc: linux-hwmon@vger.kernel.org
References: <20261215050258.15083-1-paulgranger60@gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261215050258.15083-1-paulgranger60@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:A/J1PQG+W6anpSjoXd57sbyuaPqFKz3ASXg3USLCxFwI66UU7Bu
 S91/kdziDUHtRbw4W5BHscebv7THgpEZlhdeKP3bak7kWkydKaSXNWWLblAZp1ILyPjSgIB
 MFaoYOCVBcDWJSuA+2YiVTm9IGWXA6o41Fijms617Amr+TknjG7ZvdipzpRgwd5+UvklQif
 WEiDuiitGOB6dSzXxh6Hw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:rjfnazQn3zU=;RRb5tdSw+BWFysI4LVmuVW3vQ/x
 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
 tQRSy5

Am 15.12.26 um 06:02 schrieb Paul Granger:
> The Dell OptiPlex Micro Plus 7010 needs to be whitelisted for the
> special SMM calls necessary for globally enabling/disabling BIOS fan
> control.
>=20
> Tested on my own Dell OptiPlex Micro Plus 7010 running BIOS version
> 1.39.0, using a locally modified driver that forces the 30a3/31a3
> command pair: "echo 1 > pwm1_enable" followed by "echo 255 > pwm1"
> raised the fan speed from 1791 RPM to 3970 RPM, and
> "echo 2 > pwm1_enable" handed fan control back to the BIOS, which
> then brought the fan speed back down.
>=20
> The 34a3/35a3 command pair was not tested.

Reviewed-by: Armin Wolf <W_Armin@gmx.de>

> Signed-off-by: Paul Granger <paulgranger60@gmail.com>
> ---
>   drivers/hwmon/dell-smm-hwmon.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
>=20
> diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwm=
on.c
> index 991ca9fe463c..7c8b170a9a2f 100644
> --- a/drivers/hwmon/dell-smm-hwmon.c
> +++ b/drivers/hwmon/dell-smm-hwmon.c
> @@ -1600,6 +1600,14 @@ static const struct dmi_system_id i8k_whitelist_f=
an_control[] __initconst =3D {
>   		},
>   		.driver_data =3D (void *)&i8k_fan_control_data[I8K_FAN_34A3_35A3],
>   	},
> +	{
> +		.ident =3D "Dell OptiPlex Micro Plus 7010",
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex Micro Plus 7010"),
> +		},
> +		.driver_data =3D (void *)&i8k_fan_control_data[I8K_FAN_30A3_31A3],
> +	},
>   	{
>   		.ident =3D "Dell Precision 5530",
>   		.matches =3D {
>=20
> base-commit: 5fa67fc46bb2db7e9279449e4b0ca4e375511629
>=20

