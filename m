Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469160;
	b=w+/H196r0MJsxVLyfyEuoPFYbMc8ReaIwPvG0EBeDQ8kPHl6Nocni/JBHkl6SC0orqMA
	 4X0M9HgjUuk0Vedc7J0pi0ujZ81huXxB6qe+SXlkEo0ZbXpcTmzZjjKrIgqPYJL9MIdvl
	 TFkqJfO2DkPFYQ1Lq/ta8G4Bn4AN75fguNm/oW8oolTHpdbtV+2Bcb8bsQocLNMrsdzvl
	 Qcrao2bCu9uTLJRlztw+UQO2LSxlFYtvezGHFw0k/zRM04lBY6PsMsV3K4cQ5yRQIRAdC
	 6QBmscc3Fz73eOXPzWQx6hP4IViJwNv0AxIX7rq6ovbvYn5dI7FrZDJL02pWsWHJ/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r9hEISHK54pwx7OvKVrjEuF/K7eQQPiAXfi/tvUGR3g=;
	b=i+LsB83SkwQlTxu2OE7u+LmGslXGmelY4+RdBi5N8mbIt8DL+d8QrKkwWFCbh4E5Xelu
	 6jAMQXnvd8dImv0d2mdjdbxW4d8Zkg7izcIWut0O4bmuyv9P8Hak/nl0uWzaAj4oYnjN/
	 esBEcvA7MB5AGWVycFLVPuBrYOdoqzTrtz7/uedKBvI/tsqxUIfyF7knZ3cGo5+Y+Z/il
	 iIYRF1m8sv+COWKoE2U/EMk/06/v9esI++AgDwR/eXYP3qDfDSrT1GOBAJYRp9UQ2KQmQ
	 Yx97Tf1HJiaLGX+TD/f6WiF9ZQUBouwj5HZ1EfGj7Zk1pWffSUkSJS1oadVzahHSSwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fd/HSySk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893E4606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 14:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd/HSySk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53BD41F000D9;
	Mon, 28 Dec 2026 14:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469160;
	bh=r9hEISHK54pwx7OvKVrjEuF/K7eQQPiAXfi/tvUGR3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fd/HSySk+xd3dtRqfbGeuXe7Yv4aUcSMXQG2CRKBT3CO3WPQtlqfrhYtCJ2fTUVQe
	 G/bzIH1Ek5RQ2/dKJWSlw2f2MEQ7nZcb6FXR4ctJvV8f6oas5SMxNW9MQYlO9h/QiG
	 vk3ii35Ysq71lTE5xYpgyOEBLe99QOEJRWKOMsN8o6pDkmTFc7+nPRzYIWplkkDmai
	 bdZzIskd9Ydzc7VTMQHZdZwHcyjIU/G9rnX+MWzyxQ9fAtndsswAy+kTHWC/vi7Fkd
	 QtyZssGjDshLwTYBbLausAf2+nHyi9UpB92RjNu9Xz007KOqzFlfbjlS0VFpORD7Kc
	 ODH+Tkn9JzkHQ==
Message-ID: <sashiko-outbox-290550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] hwmon: (yogafan) Add support for additional Lenovo
 LOQ and Legion laptops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergio Melas" <sergiomelas@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261228143831.1546358-1-sergiomelas@gmail.com>
References: <MSG_ID_0> <20261228143831.1546358-1-sergiomelas@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 14:45:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hwmon: yogafan: contradictory duplicate 82XV entries in
  documentation table
- [Low] hwmon: yogafan: undisclosed unrelated contributor entries added
  to doc
--

commit de776df45903d6ea1bd0c1686d041600c7fbf7c0
Author: Sergio Melas <sergiomelas@gmail.com>

hwmon: (yogafan) Add support for additional Lenovo LOQ and Legion laptops

This commit adds DMI quirks and documentation for five dual-fan Lenovo LOQ
and Legion laptops, reusing existing yogafan_config structures.

> diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafa=
n.rst
> index 73856a2ef5ae0..bf24089bcf6f7 100644
> --- a/Documentation/hwmon/yogafan.rst
> +++ b/Documentation/hwmon/yogafan.rst
> @@ -120,6 +120,12 @@ immediately to ensure the user knows the fan has sto=
pped.
>   81JS           | YOGA 730-15IWL      | 0x06      | \_SB.PCI0.LPCB.EC0.E=
RPM        |  8-bit | 100
>   83HM           | Yoga Slim 7 15ILL9  | 0x06/0xFE | \_SB.PC00.LPCB.EC0.F=
ANS/FA2S   | 16-bit | 1
>   83L0           | Yoga Pro 9 16IAH10  | 0x5A4     | \_SB.PC00.LPCB.H_EC.=
FANS/FA2S  | 16-bit | 1
> + 82XV           | LOQ 15IRH8          | 0x104/137 | \_SB.PC00.LPCB.EC0.F=
A1S/FA2S   |  8-bit | 100

[Severity: Low]
Should 82XV be removed from the earlier "82XV / 83DV | LOQ 15/16" row in
this table?  That row still lists 82XV as 16-bit with multiplier 1 at
0xFE/0xFF on \_SB.PCI0.LPC0.EC0.FANS /FA2S, contradicting both this new
row and the LOQ 15IRH8 quirk in yogafan_quirks[].

Also, "0x104/137" drops the 0x prefix on 137 (listed as 0x137 elsewhere
in the table).

[ ... ]

> @@ -188,3 +194,14 @@ Contributors & DSDT Providers:
>  - **Lassebq** (YOGA 730-15IWL - 81JS)
>  - **msourada** (Yoga Slim 7 15ILL9 - 83HM)
>  - **geniusss87** (Yoga Pro 9 16IAH10 - 83L0)
> +- **derekhilborn-sketch** (Yoga 740-15IML - 81TD)
> +- **repinger** (IdeaPad Pro 5 14IRH8 - 83AL)
> +- **Elsensee** (IdeaPad Slim 5 15ARP10 - 83J3)
> +- **fakasheh** (IdeaPad Slim 5 16AHP9 - 83DD)
> +- **Magniquick** (Yoga Pro 7 14IAH10 - 83KF)
> +- **Navon John Lukose** (Yoga Pro 7 14IAH10 - 83KF)
> +- **kennysgithub** (Yoga 9 2-in-1 14ILL10 - 83LC)
> +- **LI-JIA-EN** (Yoga 9 2-in-1 14ILL10 - 83LC)
> +- **crabsgit** (Yoga 6 13ABR8 - 83B2)
> +- **magnificar** (Yoga Slim 7 14IMH9 - 83GM)
> +- **dels07** (IdeaPad Pro 5 14IMH9 - 83D2)

[Severity: Low]
Are these eleven Yoga and IdeaPad contributor entries intended for this
commit?  The commit message only describes adding five LOQ and Legion
laptops, and six of these models (83AL, 83J3, 83DD, 83B2, 83GM, 83D2) do
not appear in the reference table or DMI quirk list.

Consider splitting this update into a separate patch or mentioning it in
the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228143813.1546=
091-1-sergiomelas@gmail.com?part=3D2
