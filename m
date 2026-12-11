Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988590;
	b=D2udAfsHWXhbwRea07GdSeSmJ5H4r8mRPjIn/5wDJY8RZaBoD2hp5xnEIBBkcEdKwONe
	 6osgjXLSh0kXfR4KVfSqjkZAcyFkbEVHP8wzBnMIlCQVi8KO2JP8xMbGHWwIWPksUZchN
	 8PdxOuM4EpoH6nrJTiGoCOzIHFNCcVv1ybdughozc9LgdtD9JMv9C6AW6iAIXw/y92oBF
	 rmmgHFDNAySQIynsmEEA5ouPV8kOQIo+vJYGiJooLyqYvfW/hy7BaSNaGjkM/UN1ns9vT
	 XuuaoC3y+ZpizZb4x1sN5mknaoP/5Ub9YpmO/KhUkg0SQmBPiVLZr6mP/7HLCGTlucg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
	b=kODs0vKgk1Q2tJhSeMfNS9XMCXB6AZ6CBjoWURDoRthLjox5hJTi4KGb0UhHBZlcSwKv
	 F78RB+DATLvma+4AG16Bjki8tJJxnAkyGIy+jutTnqVflsMKChsrlj4XP2Nlp3Zsr3W23
	 0bLZPJEIhrj5+5WbAtFKJ3wsmTerBu+8ebZ6Aw6l+z8EI+DCvag4gRssn/7eI7AKCPG0u
	 e+J3dpDLZlPcOlqNJSzo1DAhJWSNQAbpZBYCBynnbT2wGCMhXljtuDiUH3OTDKLxCPsOk
	 Ei1HAddUxGmnqaHEfN3FnbahulnS8SA9w7hlQvsNRYcQCxbGka4qkXvNf5eVIQo1Vqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k3ITnB4l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNH+lJo4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFF3606A31D
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 11:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k3ITnB4l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNH+lJo4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pV1w2019501
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 11:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=; b=k3ITnB4lmGnPpSuB
	/cvpa7I5lJdsn0V8wKDovNCQIR5RDag+2RGAXox4Zed9sjegWJTAx2bR+Q+q90sp
	9g6iI8yl/L74GOrk8HIUpwZwzdSr55iThW9Fla0GdH0DBxSfQna3mTb41R1ucffm
	VrUsmNTE9NZSh6y04aDpxkrMVUfJugnP71xVZUpdv9WtN4bH9sOAkHBarwFUCZll
	IeWishBfWXpE6YgKx0+zu8nZgDtZFqXD83fy3NSLXv0De/iKiBuJUQqBeg7RXoV2
	jvRYpGq+Oywv8DPO92sgoU3ouVqa5EamCEcIa1XxGSI3g7g/SDTgPJ9G3GvfjXUU
	6levtQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u3y4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 11:29:48 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f033dc37cfso7052305ad.0
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 03:29:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988588; cv=none;
        d=google.com; s=arc-20260327;
        b=XKAzJOzvszYZzcTu/aV0s+WsyCIeIk5vaTL6LmK9l41TkesRecvcr1rEftgYLaYewn
         ynvRni6FdFybomPhM0T3+xdriGwBLTQ0LOD8BwyMuEHIIM4C2yn/dA293Wnt/yeG8rkU
         tZvcKih1mg8cvyiawXtRLVFCDzafSobomZfe1H/jC5xC/DIqCcWzWxzonNIa99PRGZHn
         RxRElcpuxP57vsB5HJJ0O3qeTnZ3NejJ7LmN99nJMl9WChauY1sln1H2FklXKZKiqcxi
         g9vHQL7WRls+kzckFWWxHBa3WMJ68DKsU4xDMkMUEnOqb8ss98ORy8ha2M5m4xVyr6y1
         kyBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        fh=9OzMyqpUmjZZ8HC1GW/lLKkv+AtYgBr8dR4yMMrMnuM=;
        b=fHKb9vHPVnbwabONc1FVp3kTBBA8ZM1q4H5RNRH4Dj64h3Qc0vNFZzXnIs+Np2Nt/y
         nioj0FtO/o14EhuRCs1PQaS0ZCPFVN4Y29Hl+0ETSCzTxtZ6Lal7RO7C5jX822f8750Q
         a8vYkaT8s3WSqu6XxzeYqEZjmcSpX1eFW0bC8XdaWhiH/ICeafLpFRA9njKkE6R3hr/w
         /QG3uRa+xfa2d7Az+W8L/x1Izw3ejNV34CyWmumjWE1CKm+/8fkmqfVOM3f8IhmNkwaO
         5pYWrAXo6y4vhVDldG/iWUpRpopPlF3vdY1v+jL3qs4q1YRaH7eb7ibyVfpJ8Nm5dP5D
         P1/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988588; x=1797593388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        b=dNH+lJo4TUDMzyS9swO1ry50cggGCTCWRDAcZyhk/2I+ZlAYkmF2dp8XuBfjjCuSZh
         b9QnL9SQ5p0GTo3qqkt4wVjtHF864JpcSA3eaZW+GXRC1I62brSwa8+u7ADQe56dS7TP
         l0fPW8aRRGDGZzZCWFPMPy59PqUI4RfSHq/lk3ZPK0WNhJK+ghU8Mk43jsYuzT+jzsei
         tzGawQ/qdtFra0YmQPw2MH640s7HUazVstgZ8BxoGXFV73KPyB22pUm9tLrIKfdzGrwi
         0EBNS96RY20Q3Xw62kQU1al+X1+TK1MtwkNsAt0O7hCIS+5fSLD53cPp0ytOtfmuoa7J
         z2vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988588; x=1797593388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        b=sU9DL/VNIER/WBw1f9PPRoAW6LBuNTQ26QcjgmboWNSd8VMG9Xk9a+wHu40FJ5aKS7
         oH4rZwICGpvAtxz9FYvIUar2F/ZqgPGxoSwbIPIh0xzugVy2Eio8+RXG3bS6yuZdPJON
         DqlE9oKUT8pv0FYMy82vUE9fT2pbVezrWWTVwOEfjMggAMW1QZFpAVeq4D6874JW+uTo
         ucRlYWn28IlCBBppBHrRx89gYRy9Hdm4lvoIgQNWNItFFFnJ9FknTZfwhFS+MZ5bGtFL
         D2WEsI9OubRrza425Y1e3JvOgFChurdFOxKpd11or5hwVldisH/CscCMPmzRAXHgUg2b
         SPyQ==
X-Forwarded-Encrypted: i=1; AL+hErElPozdeQSUwL8EwtwoR2mOTyOvhpW9TMnOI4j+qxcbhCkXlnaAzNvzLNbrfTndLDia3ZkyA1ylyxs8yA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkTEYciEekbtFU9mkpLlSaJZs9CpTQjcwNca/XME6d4gGLl9ov
	xcGx/Lof9JMvZQ6a9TUcAlzFJYOwiMnhoKjHrgZ0S4/TEMjXK35Zbux51RQI2BDPC/qn+vBDAUz
	zlhdqqhxYZqi1TLCqS6n9h75jIETAxkevrufLaB+TN5H5bnEXngL306QRfaJmd4jF3AkqH4eyCe
	oS4gKy5WeUuCfxuWMYDTVrjvGjHgLmOU0XeGbiZt+r
X-Gm-Gg: AZFdTZdkFCLMXIWHKhgmobWJh86KDzdqy/Ox19IRlDSJxgP0DliofBf7CwiEB1APmKA
	4PhxfgZHQz6HfjSe/RUxeAXIgEwpdYqiT3YyzclE0NB/IOZbUNQ9B2eZmIkM7/Z43xcdNgc2GjQ
	tz/t3hbNaxocfyir2+EPTJsqNXPMW6wFowllNtP+XvfQOhF5psI4xL0Ge3hRJp9Yn0fdZ0
X-Received: by 2002:a17:903:3c4f:b0:2e9:6c15:6b2f with SMTP id d9443c01a7336-2f47bb202d2mr23931835ad.25.1796988588198;
        Fri, 11 Dec 2026 03:29:48 -0800 (PST)
X-Received: by 2002:a17:903:3c4f:b0:2e9:6c15:6b2f with SMTP id
 d9443c01a7336-2f47bb202d2mr23931555ad.25.1796988587764; Fri, 11 Dec 2026
 03:29:47 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org> <20261211090722.GH49569@kernel.org>
In-Reply-To: <20261211090722.GH49569@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:29:36 +0100
X-Gm-Features: Aa3M54qlIjj0vBD5NPtuSPzK9VeAEFZzrwGznMHSLV_zD6u3Pyg4rmo68rQZ33g
Message-ID: <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Lee Jones <lee@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        William Zhang <william.zhang@broadcom.com>,
        Anand Gore <anand.gore@broadcom.com>,
        Kursad Oney <kursad.oney@broadcom.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Rafal Milecki <rafal@milecki.pl>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Guenter Roeck <linux@roeck-us.net>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
        Ulf Hansson <ulfh@kernel.org>,
        Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
        linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX0aU9LVMXSGCy
 TBYBmFsUzzA/VuR/w6Vj++Xs8bcG/IeJXLgSDIx0w4kG9wpqdUpV7mNR1VfupN+/frbRwRLM77i
 xLhtZBoIy43AcWQQ7wDwZ+zd1q+yYJrm4IxAxkqSdmu6I7lUYt2H/U5/Y2YVhOiFcgmG9v4nu5r
 WSuZuIciPfscCLedB7A+9IVWS3OdunnDC3Vixk7BiJaK43j4XZm6bBlqwTubi6VKevf1JoVqRgC
 N1Zsl4YzCbACcSESY7Rr4FnTQaojVakVRelIYg9aDZr3Fa8mmYdwaOvZ4H2al/8Pdmgt0c1zK3s
 1Xt0G6BCpthfk9Moj84P1mR2ppNeanfdPk0RPlDPYk3drg+3/mcyYjakhrmlSi8rahZquI1qjqh
 IPLtY2cVWYBbpVVs7y+JJyLIvgmZZ0+89ox+2G40k9ctQx869CFIPQmNwCeWontYirOXjDPcFRQ
 hvxPdkR9is7tCRqMAYA==
X-Proofpoint-GUID: LfHbKIRI11ImPBLCnCbifQMngcSV2n6s
X-Proofpoint-ORIG-GUID: LfHbKIRI11ImPBLCnCbifQMngcSV2n6s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX1iSDKjOoKbLX
 uK0JKR9qSFexPDKDqYXYAN/CRXU0OoXL37PdGg50DW1zi0IGUdNJBPFnsO2GPtxns8aEZ4zWWqR
 BlWwis3C9hRfgwJDWURkeiKdTTmA29o=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bdeac cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=x2PwglnII_wofU0jX9sA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On Fri, Dec 11, 2026 at 10:07=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> Enjoy!
>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-clk-=
hwmon-pmdomain-reset-v7.5
>
> for you to fetch changes up to dfd4a7553060162cdc220ef82fad72e2b3133abe:
>
>   hwmon: Add Broadcom PMB PVTMON monitoring (2026-12-11 09:04:06 +0000)
>
> ----------------------------------------------------------------
> Immutable branch between MFD, Clk, HWMON, PM Domain and Reset due for the=
 v7.5 merge window
> -----BEGIN PGP SIGNATURE-----
>
> iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsbvSAACgkQUa+KL4f8
> d2FOXQ/8CJhtdiYI+2nkez5ldqpKgtHXpcm1EVkFVj/meZRjxkv7GxHkog3yVzyD
> nd9mro18Ex0ZFeeSLF9J9nOORwxuAyq2DcHMJ6oou32S5ZB8QId3HUDkY4fx5dji
> Lz9I28HnB/iYz3z0c7La6/p3a12RCeyzh3zZpd0KQaxk1/W5tz7rL3YW68L2zKh5
> l19227qB8oAbTHwWx65dyDsaFNZy/xO8y8C5/uRiQ+Hcy0FqEbsZN8VtszuCIuPZ
> XzgtEo556A1ld/Gq5OQ8VFLflWzo9M6kIbAoPIniLlv5T70WoGFUlLpCM0a7qD0y
> IbEZJaGLZCqfveB00O7SB/4uMcVhZ2V5JaRamDVBDrZVY1DUjpvDAZZgM+TKg02D
> J2JeiDyc/4kKew9zCyH7yFVTuPUra7n4BCrpmY00AiU5dk4i1rjBhbBBzKnUnuwD
> Mr6I83KOlQO665IXGSaetu+1+mQyekxmVSZbjnPI0K2KFDqAERbY2SD16JF8pMzA
> WMKTgTI3hTY8CL7jRegPvwLgIa8dB5Hn1hhpaZhQH5Q1YCcqC7vnIbALspb8a1EE
> Kl34ujuBx5h3pa8fLN+qzyqqjOpOAyL06Spjn5OzQKvv6JWRMX/PedyiRfrzpzfJ
> c9oSr7whuh01R4OHEWTbQF1UoEpttNNxmhz49gVmAGpjlR3HI+c=3D
> =3Dz4AM
> -----END PGP SIGNATURE-----
>
> ----------------------------------------------------------------
> Linus Walleij (6):
>       dt-bindings: mfd: Describe the BCM6846 PMC complex
>       mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
>       pmdomain: bcm: Add BCMBCA PMB power domains
>       reset: Add BCMBCA block resets through the PMB
>       clk: bcm: Add BCMBCA PMB clocks
>       hwmon: Add Broadcom PMB PVTMON monitoring
>
>  .../devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml  | 238 +++++++++++++
>  Documentation/hwmon/bcm_pmb_pvtmon.rst             |  53 +++
>  Documentation/hwmon/index.rst                      |   1 +
>  MAINTAINERS                                        |  15 +
>  drivers/clk/bcm/Kconfig                            |  11 +
>  drivers/clk/bcm/Makefile                           |   1 +
>  drivers/clk/bcm/clk-bcmbca-pmb.c                   | 382 +++++++++++++++=
++++++
>  drivers/hwmon/Kconfig                              |  18 +
>  drivers/hwmon/Makefile                             |   1 +
>  drivers/hwmon/bcm_pmb_pvtmon.c                     | 231 +++++++++++++
>  drivers/mfd/Kconfig                                |  12 +
>  drivers/mfd/Makefile                               |   1 +
>  drivers/mfd/bcmbca_pmc3_pmb.c                      | 291 +++++++++++++++=
+
>  drivers/pmdomain/bcm/Kconfig                       |  10 +
>  drivers/pmdomain/bcm/Makefile                      |   1 +
>  drivers/pmdomain/bcm/bcmbca-pmb.c                  | 279 +++++++++++++++
>  drivers/reset/Kconfig                              |  13 +
>  drivers/reset/Makefile                             |   1 +
>  drivers/reset/reset-bcmbca-pmb.c                   | 227 ++++++++++++
>  include/dt-bindings/clock/brcm,bcm6846-pmb.h       |  42 +++
>  include/dt-bindings/power/brcm,bcm6846-pmb.h       |  12 +
>  include/dt-bindings/reset/brcm,bcm6846-pmb.h       |  11 +
>  include/linux/mfd/bcmbca-pmb.h                     |  11 +
>  23 files changed, 1862 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mfd/brcm,bcm6846-pm=
c.yaml
>  create mode 100644 Documentation/hwmon/bcm_pmb_pvtmon.rst
>  create mode 100644 drivers/clk/bcm/clk-bcmbca-pmb.c
>  create mode 100644 drivers/hwmon/bcm_pmb_pvtmon.c
>  create mode 100644 drivers/mfd/bcmbca_pmc3_pmb.c
>  create mode 100644 drivers/pmdomain/bcm/bcmbca-pmb.c
>  create mode 100644 drivers/reset/reset-bcmbca-pmb.c
>  create mode 100644 include/dt-bindings/clock/brcm,bcm6846-pmb.h
>  create mode 100644 include/dt-bindings/power/brcm,bcm6846-pmb.h
>  create mode 100644 include/dt-bindings/reset/brcm,bcm6846-pmb.h
>  create mode 100644 include/linux/mfd/bcmbca-pmb.h
>
> --
> Lee Jones

Alright, so it looks like you decided to pick up the bcm pmdomain
changes as well. I still don't have anything queued for that, so this
should be fine as is.

Rather than pulling this, I will just defer to queue anything for the
bcm pmdomain until the next release cycle, to make sure we prevent
conflicts.

Kind regards
Uffe
