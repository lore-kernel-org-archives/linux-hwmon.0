Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490066;
	b=LUyJ77Mmfk8ybpEUZJJl+q8HJfpfcUgrtsC0bJP4o30B6yEf1wuZMguy0ICQbG9TQ2Ss
	 Raqry+VyKFxFTQHonZ9u+T/WaZlhGQ5Li9ItY8b80bQ3CB0+F7gS9BC+gtVC5S1u4CbTq
	 XgLrZNcxGDeGZ6M+Y5AVSwY2oOtqT7dXfYwRbP+b9AV2pot2JsNiQYADN5BcueVjZ0/rC
	 oXqYdjOx5owO1xgkkFhHd1jH7lF1eEw9AGKdE9sybP+wNYPfUJlb4NG7iHgIadkl8VVTF
	 wa1SzXNguqt83WxtTQXHgNURNN+sh4vpAR4kMQSr9VPh/fL/x3i80FV6YEnATNnYB0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490066;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=5tXpzuQm9zJrtL/NfZ8ZudblynpUtummYdT847HeTCU=;
	b=5GN1IwQzVCE/pQdCxHx6B9eRsWRrKKSuDUJss5gGZFEgCnxWhkvMYOhHneiqwWCzsZmT
	 T1qD66u/jjMnUOcCV/NXoov3/cx0yQuTVrtTpeCC9wFuspLrlOaHO8mNkgfFgT5I7s6yS
	 xkW4XW3zXDq/xl6m+qMMsHdYON2gln49x6Zm7p+UxhvygmhiSBWzRo0JClepaERibKkr1
	 DFZkgi4N8lZfenqHKq/rZpNU7GAJ1YO8Lj6NEO/70StXayaqpysPzJf077fNDaOyIGyuI
	 ckGSWL2S7eSWKz9/eFBbqAnKE6vpthMp6UOoTdJXM8nSm/otE8vvr2dK0SIXPJsS4og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ZKOvERnJ;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD633606A686
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 20:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD633606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ZKOvERnJ
DKIM2-Signature:  i=1; m=1; t=1798490063;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:hEodFWL5BP2cFnf8f7IjagihSB3z
   OhZcMQ9977guzrmBiteqA44SpeVi29LJMwf2KIekPdkVn6kQbITU6rlZzio+2HtYX5J2wheyZI0
   C/F4vm0q3jK+IbMzPlprE++CBo/PAtMNs8zEi8shZHqdZXkF5pIH5mLgQ4N+L6fqvi6B8uDE5ro
   4joQiDrecRoM9GjXw7iwvgj96c9qmdVMSi2lFozMo/u7PfQUoaa76QTRr71OdhCHMmRPYMlNCdE
   nPxCIgnEcoalVmHpkfNHRwHM4yElGpA4tKiQyjOO7SYw/4F18+NqJzl1c4HjFYtBJR40UlVL3zc
   /MYU6vLzFCrI7w==;
Message-Instance:  m=1;
 h=sha256:
   9j16NN76WhwQwqlXVihqKVj5cNmLuLx0h49gkQSFBuI=:
   kcZLrwNrQWn0/sCJjpLrHZd7+0K6XaFId8NStc2V/zo=,
  sha512:
   0bBa2ECY0QsF2kavnCNRX+GpBaFBZXCxWbWPJaCwEjAnkFWnw7t52GsBNfsg9ops2JYFvGfGO7IW+qMOVD9dgw==:
   0KhBh7Zmj22Gj3ZU13sDlOg2nc/SW+MYwtSGyXHYTUGvkC07rjmfR+42MGYD8T1nJwwCDE2cZTTGTOfdTzNQZw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798490063; x=1799094863; i=w_armin@gmx.de;
	bh=5tXpzuQm9zJrtL/NfZ8ZudblynpUtummYdT847HeTCU=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ZKOvERnJ3ymH0JxlcYQ5JdoVlWyRNRTzlwFbxW3kGb41gU3gZIYxaakk/CUqu7DY
	 k2xQ2ngmQcp9uzbobl6pAkZjnnUlATzp1aE67g9j0mD1JJvqIL+y99aqaMYQCChFw
	 OXO2Z7WuHAnpzN1KDagOcWSNtRosTviKgRJFBxw9J+mdxrFuasjvk6pVYvO1MLqnC
	 v2ckmcxTkeom60SULxWFnTvgUteCqXejgId8tEcu1lIsasz4By/gmlsTE6u8Ci8Jd
	 SfhCkUNXKayCNHPHS48AAkUgilIeD8w3l85guafZ/wx1uMJ5PbFSnvMb76Kz8adjw
	 pj9Pi7V1kL/tBF90XA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MUowb-1xrJpW2NP7-00JLB4; Mon, 28
 Dec 2026 21:34:23 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: pali@kernel.org,
	linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	james@jscardino.dev
Subject: [PATCH] hwmon: (dell-smm) Add Dell OptiPlex 5000 to fan control whitelist
Date: Mon, 28 Dec 2026 21:34:01 +0100
Message-ID: <20261228203419.317258-1-W_Armin@gmx.de>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:scjjHdFoYi+q4MGLGqZ6jgjvx/ir+Kj5iKEsBFqBNqes1rIDc9i
 n8hTwWwtCcO1z7MGxj+qof/fZ6CQhD/g2eSdb2YBfl03vvp8NlzcdEnKVfYORR0blmqzaYH
 KRd2RCSIVI2v/D40rq8/WFGWD0imczmS1RFmUp7R2O5mtTmzgLt5Mqlzo0lG8cLXS+N7IPG
 FmgvzGVS/jiaKm9k1ryhQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:QrcwZNAoeR4=;YZjc8kIx3RwKCR1QEFxbmY0WeZY
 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
 0Q3MkAHBS3x05LO

The platform firmware on the OptiPlex 5000 requires SMM calls
0x30A3/0x31A3 for switching between automatic and manual fan control.
Add the machine to the associated whitelist.

Suggested-by: James Scardino <james@jscardino.dev>
Tested-by: James Scardino <james@jscardino.dev>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/hwmon/dell-smm-hwmon.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon=
.c
index fe2b65377d26..a6300cfb6abe 100644
=2D-- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1672,6 +1672,14 @@ static const struct dmi_system_id i8k_whitelist_fan=
_control[] __initconst =3D {
 		},
 		.driver_data =3D (void *)&i8k_fan_control_data[I8K_FAN_30A3_31A3],
 	},
+	{
+		.ident =3D "Dell OptiPlex 5000",
+		.matches =3D {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "OptiPlex 5000"),
+		},
+		.driver_data =3D (void *)&i8k_fan_control_data[I8K_FAN_30A3_31A3],
+	},
 	{
 		.ident =3D "Dell Optiplex 7000",
 		.matches =3D {
=2D-=20
2.98.0

