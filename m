Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003463;
	b=s82KqxLXPDFynHiIKMgjVr8ZH3LMFtj59fvYY2FnOaxKlKwThJS3aMuHt6GYN6OCEE0I
	 JkPMJuZDZI23B2PVjKGepskVQ2ZLWdVNBWTeqwPpwzJ2FehqxOrixHwdZ3ZI57d5Xehbc
	 xcy3G/AJ5q4FM07QiXI9fVphrGVlLpgI9kvdeiofDYXxzgmiOMMhs3NmuRYDyl2XHniBY
	 6kHqZq7teBnMAURlIg8wUHxjAuaZ4cqwmTlJmzgq5NzNClevHVc+R5XIx81bTiIxX2+XJ
	 LilNDwrT0Dhkjl2NLzzFFxeIXSHKA9ISJKA5MWgs+waJrblaXiH3N77R5hMa86B4vLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
	b=2e195LaTvN/UmffBLCuWI9dzT80LIk5O3pazCYq038fUOVXk5eEFMkbkCHxYFXUFo2t6
	 E21ZTHGHmXhr2LoBYaRHDib4RoDly/vs1U+yWgO3FJAgd3RkyE2SYMoE69TwaLT/Ia1pf
	 41/R9xlypP6hOv90IjA68v+27AXEoMkUuRjBGBOPjVb+VinAFRyFjQkMItnEINlj0pyjK
	 rBnuGip6ma5eQA7VqP5H3FvxlEpEMjOSMybO8r+H2X41ZK8vocA4XtyKgvtN2nvSTUupF
	 EqPjbbwQeWH5Fuh2ddztgkNarM7ytnDiev+cYDioQgzAxGxEP6slYjd3azD9neuc11A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVjBWHR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4318E606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4318E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVjBWHR3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvLVi3192392
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=; b=cpyPWq6OzRocmPHm
	f8dOW0E6nnRaKjFfCVBCXNM0qD/lhmjpE+obxToGeLYSIiZTqQqmhK7RD65dlptF
	WC/BonX+duqKDVXil3HzBkFYGX/78utTEZQCAvrRa87YNmtPL6OEmL1MtnvnZVBM
	JX4KYdaYSReq+ngPWM1Iuy9/9EpP4r7WiZgdlIXD0rCjYOIfL9zoyQ/3gQFC/s9Z
	Lh4I9mLVwVNq4NkLhbrse3RISmMJbaB3EsrcI2r7mvYdNWXYbabQhr6oSPUA3PjG
	t7H//+phanLXf2zGGSc+o2S2U/dx1j6AmhCViLSRZFzJxYw15pngLACee3vV6MRf
	9skjew==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbb1nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1040157a91.0
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 07:37:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003462; cv=none;
        d=google.com; s=arc-20260327;
        b=fO3O1Aynf0dIc9ynG/zRmxtkghvBUfXXomExSUVqrt2wvEmdGnKu/JowkDFpN5GhlT
         lRcSgf9FgKlS49LE+RUy9gUpK0WXlOrp5znLkNJXJivyCKrI6QbPWx1bOWLaStCux++O
         ydCSMkp1JqUcwzrMHW/k4Qgd80KelatrHX/O+0N4T2pMF2gmNPKh8vDilQgMeW7+k4rg
         BLgb2OwRq9w1A52O9wGCUbxZfoW4ACGdmGGasOHhtIySOCKyrhnc1BGHQdD2Tzb6ugL/
         IKRSNkspm983Jam3Ow95omyicOP7RZuNu142K8xgdxzIfPpHX5fu91hdH6M/JgwyFCrH
         a7RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        fh=S0hKPR3WYnRh7lkOMJGy2OGBK52/5Z7OhFgp9c1HtPQ=;
        b=TWnBYfCpM9Iuz3seQ3Etk99yB0f1QehwmAPBJbLpEoqmbXEq05w0WRgMicRgtgJSaS
         GYNFyWwEWfQxvgtL4hdfLhOJT2KB000mof7Ye8AB0moCZV/iw0GprxKO6kuy2JfoJVEL
         ZUBXNoz8YT+aBWjZHKU6xD3BsH2T3E98A1oMGznjGwJXwA/ARDwXWxKXmtWGxYZkqjIM
         C2pFjEVnwwtvY+sWy/RF4ugvXJWOp2UIhm+eNsrDKBKs6hFD9Rz8LJCYxgKq3094yi1K
         yZCXIRckz+6ue+AKb/5wqGxg7RZALIv119YMt4U+ZGm/bdGGsyUUL1HGHm9oq3LVH+Ty
         gAAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003462; x=1797608262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=LVjBWHR3KV0/umvJuMzdj/K98J9eQvuVv+2KQltJKPFeR/bzzFPv56wm6a938KcjXB
         izdi17k3U34KQEDIh+2/vf4zuF+mUpdmI7f6ul9WwZewn2sy+hQr/tfBa+yFDM37dGvk
         LuGwVmMaigPzAtIH5u/8qRueXH7WJKbfHZDutpI8HRwm62FPn8OPmz40mcWxCTVdjd/P
         7LReTyaTHzkdyDTiLuFJO6NxQkbKL7N1+sXzL79hfJfSg2GwcsPE2I4X4TPd5nrDbrZb
         GuHBhjbUNXTQ6mZiEcFbXlcXB14pYqKEyyGdnzFTzcrxZC7Ibw06OO3WwoADommL3Vhz
         hKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003462; x=1797608262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=CqXcrwYebcxYdOsro+rTBT33rAbTdSokbtoqr2BK6Dan8iDy7vBEYkfdc4rxfsUbPG
         3LVdokSNEowg+t5NUiDVLdEiwbUMEzZc8RWA1155WSr1DsHYVzANmfGf+/ttGP9NeCqG
         kAtm/jvdvsyGjt78VyKePeaFUyxfdq3nTf0yi4Ab6qiFA14NIdqLXueAY3HErSarLFxK
         aYdnfFNlRAVOqruqL63aEFbr1PUflUdug4AQ2YZjpZQQP3mh2meLsmtOTR1ktqDOVNH5
         yhPU41LTs+gJN1P3iPYHUXoS1shaIPga47CPjzpd0NaUNvY8GVXIh08OtmQKTyrgsrwt
         sV6Q==
X-Forwarded-Encrypted: i=1; AL+hErHVSVSEwOI1nSjjEqU5Dla9P2qB7ihXQfn7XRho/07P4VWXsJgwNlsU96juatnrWtlo2VLclob1Rxtlqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgMo2U+8uQmQxl4hdzOcDRZbaMiofh5zCrxhS/t/0hjPu5gU1q
	N8o+1V0M3OBrwQ+9BJJ90lSX7WCks8+lzYLovu13MMnkE4HUzhvBkG/RP/zFM8uDLwNBZt3zq8u
	1ypP5CC/fEdY3qHw1hCMT3bbKTK2AsWVM/bKeOkMko5PC3nTU2j4FPC5TKPUhnY0q0ItfJVFebd
	O9OA1I3BChgCh93CcbiVyUQpbTWvftynOe+Z8npEwT
X-Gm-Gg: AZFdTZdY5Zp5inWwA8SNqWGJMyhZWLQyOoYBMp66s99jeZGgZ3q2KoV0BFyzsvI6PZs
	aVLVioFrrmavIDeM9XfoTvIq9ygeZCBIHCozs8d8ceTKIZBLnVqZdxt8g8YLW8u/Cm7f/7qSQ6y
	FWq1BYPUnabrj4W0sBLk8nISrrZgU1wvTMuyuFV17R5z2Cw7vA8tU3N1u8kz9w1x5jXs1g
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8ba8527efmr2584136a91.50.1797003461709;
        Fri, 11 Dec 2026 07:37:41 -0800 (PST)
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b8ba8527efmr2584096a91.50.1797003461242; Fri, 11 Dec 2026
 07:37:41 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org> <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
 <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
In-Reply-To: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:37:29 +0100
X-Gm-Features: Aa3M54pyy00VIG7Y2cKn9TuzNCWjxpPZGp1q9qAG1GTSkrMOyi6ZdcQPE69UbO8
Message-ID: <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Linus Walleij <linusw@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX6fIUkgaP5ECT
 k1vbv7Ov04ujzLmc//DlRSgrX3HXpYBSkRwaEy1vKIZM1gEJ8DXLr7Za4vfaKTOlHMznOwYjc29
 oqoCiuGa84KOIVOutdcYokf3GnvmB/0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX3AaKPgjckRku
 5j9rp5TP1DFVMZ/kZ5iusqU3w/DBaK2gr/5B9banNg/Zrs/nDLeGOEkvetFDNJOv8+KrF6gXrk7
 lw5FoWEdtIjRJq13USswDC+iQeNWV9L6I5xUS4f5VmEIdKfDkBkeJ4Lw6gW66wgemTwZmQQ1P9v
 xCmSDFqXqY24RKRpYR3Q0jMnWr5mo9bVw7jmw3xUHY4hZFwknHlOyhWSqQz01HoPj7QRlLJQs4R
 msR66Tl2AJSkBJXAyY11+zq00NI6srcwyjSbzr62ZeoXwD079CPU0Y8LfOIUuZsZ5XQojhAjEVc
 h4M5/f6ysw/c7TShQRAFytfjoANwTBYEfAUz02I47D3DGcDXwXWFSYpn82JiJoOCehwuFvikj6U
 m1gGJZezFYL1EHJ5aDy25RNQ0AVLSzdK3nu8YyyK9RZyYIGrEktumYV0xg5XqbqXsYiDd7xDYpe
 1G0JXGrQhvNeh25xwAQ==
X-Proofpoint-ORIG-GUID: WZaoAY4ToWV4eQqaCREbMmUjEiDyPjk5
X-Proofpoint-GUID: WZaoAY4ToWV4eQqaCREbMmUjEiDyPjk5
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c18c6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YbCnAuTVVcHcSjRvd2IA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

On Fri, Dec 11, 2026 at 2:16=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 12:29=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
>
> > Alright, so it looks like you decided to pick up the bcm pmdomain
> > changes as well. I still don't have anything queued for that, so this
> > should be fine as is.
> >
> > Rather than pulling this, I will just defer to queue anything for the
> > bcm pmdomain until the next release cycle, to make sure we prevent
> > conflicts.
>
> The driver is pretty simplistic so I don't foresee any urgent fixes
> for it this year.

With AI, I'm sure one can find something. :-)

>
> Maybe this was the first MFD driver with a power domain cell?

We have more I think, but usually it's better suited to use an
auxiliary device/bus, at least if it's the same device node that is
being shared.

>
> I'm kind of used to Lee's large-ish immutable branches since there
> are often GPIO and pin control in the MFDs. If I see conflicts or
> new development I just take a deep breath and pull it all in and
> put some fixes on top.

To me it is case by case, depending on how much there is going on for
the driver in question. If much, it's better to get an immutable
branch with only the minimal dependent parts.

>
> The only problem is that all the other commits from that branch
> end up in my shortlog in the pull request to Torvalds, but I usually
> just write that in my pull request letter and that's fine.
>
> Yours,
> Linus Walleij

Kind regards
Uffe
