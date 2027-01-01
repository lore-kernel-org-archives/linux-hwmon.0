Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843402;
	b=2QdOKWW6WOqDUB7eqsT+zrdU0yR5ZivkVJuMEjltQRIxIvEbexpb5G5MQZt5ppiYiymv
	 VSF6nVFYaWwuEUqSvms2me2W/hUmY7A48PEyCZt7yrnwdAI/APf6l7xCh/C2w4t+alBOt
	 OkxQmFdWxn8/9GKbfccTsMZsbAaQg0Ww6uuWDp2pfWZidEIStJNylwKAQfzUGcAssYAX3
	 fVHdmiTDMw20WVyZputHolbIY8F4F0jJFTsObMmudoizDfxFVbGUU2xHEHymr4djj50wM
	 fA8eDZ6RJganXDBiDXwD0PiL/y4wuXi18zmXCosyZp4Be5YLnXOUeWUCwqB/PfmNxSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843402;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=p9mSBMIQlGf6RKeOqMC62vzdDW7xQoX9MXNNt6DNuFQ=;
	b=DH9Xfw+HEOpfdAvBkJgSohKDrCBfifeX16pcSbnsqk3PN0fhasGNCCc9psQLabKj4Unl
	 qbZz5gn8rZdfYyMobahdN8A1gPbu1j6iX4Hm/SPiqIqc4JUj6XL4khgwp0A8z/XYlCuSH
	 gDNQmwYW93zGMbvBSMEP5OuzaDcdZbImSgiCE2/0C7YYnd62iCK7ZcjtdLRdPNBl9QJon
	 XeZlJ8uCrWNLiVXRi3Ez3GPqInFIrVtFofWPoZyiy4+46nCHROI9IJijpThmJl48yKwhA
	 mMHggPX25J9oU9PYKKTwoAz+dNa8iCj2uneNdrOYVNDlRp1S5B4TWJSJAJaaQjSD2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=BN3PYdKj;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44504606A31F
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 22:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44504606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=BN3PYdKj
DKIM2-Signature:  i=1; m=1; t=1798843399;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:jp5jhgTRHL1KxPDX1xalwezxsEn6
   BdG7BjAI7IBoEC9ACBhOkTl3Ut4vRMNtBnDLUS3TJ/MT90dIqevMIlMkXQlK9VBp8ss9/Y5QvLZ
   zFev7L3Pbd0EuUBfafnO5d1RDcqdiKZi6gZRRjxdi+7xnff2863ZVQub4MEAFtBQqSwRbeMw7KE
   eBPVd5JsREc5seSfGHWJjLRniDOOw5TZlx9mBW5uAmjNd/d6V6Otd6YBkXju8rv6gyB/fy03not
   mG1pTH9TJ5ktzKudyuEojbvMfLTi6wXUKt8LOVHfs1mjoPcYMPhxtlAGJpg69xm+7n7zxlhx0Cn
   ioIYpM7GMM2opA==;
Message-Instance:  m=1;
 h=sha256:
   u3CETnoRljfPsg9GhsYPaOpZ4YZ8tGPZ4z5ATWS+LHE=:
   MuFc4+8V7fM6xJMsBNuNsuux5Xg8qKRj2aTTSBS3UIk=,
  sha512:
   3qHA6QUqPsIwdkOGNLYB1y+4lqJZK/q2nzgl8Le0Y/bTUwX2mAjepet5+6BCXcn0KzhAXUzjceAbjU1COjVDzg==:
   4sF5Bkd3wJglpc6rhpH+vgmOL8/Ik6bsZuc3cmYKbozIVOOW8Dern1/F0GfXBr+QrowgIEddh3nBQen8u8E6TQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798843395; x=1799448195; i=w_armin@gmx.de;
	bh=p9mSBMIQlGf6RKeOqMC62vzdDW7xQoX9MXNNt6DNuFQ=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=BN3PYdKjI1avRywSzEGyOM4jfKkzxxof10wCBx66XA7Q3q3xGQFJK/UzVaYIejit
	 8X2oaa+hZ/CtML2jVP86c+nApHAzNhUkBPIihluHF/FAxOlgqwBjh1ePQ+7hpaVbN
	 Z0JkhnyzWi59TrAG5eMnxJXHFaKsoBvONAOM/NDyWOOa+fjso0Mi+a+WMcBj9ddtS
	 2YrfgNn91UF7OkQSvPr1BGDDxpClOAyjwmAfWdFD0lsy7lrg71AXps0IC6dKZpsaI
	 cX193Yu4V8DyhWtM8BDx06wjJLqmP0m9S8JGN7WckIc/qN22YJK2J97P0A1g3mdht
	 GcrL022KPZY5OeyVjQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MDhhX-1xcqve1LSJ-00ByLT; Fri, 01
 Jan 2027 23:43:13 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: pali@kernel.org
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	pedro@innecco.com
Subject: [PATCH] hwmon: (dell-smm) Fix fan multiplier on the Dell XPS 17 L702X
Date: Fri,  1 Jan 2027 23:42:57 +0100
Message-ID: <20270101224309.11443-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:kdtngWW7dainmooZDvs8WPQTzd6Gh0EBYxSo/PfftevFz03L6rr
 Acjs4vSupMuh15+CmXqe7D/BSerNyAfdLcg8630+g+dh6+ZaQccJpQg8lwhkkK9ifnICxra
 ioesHpPVALkvj08j2rcApwCyt5bc1sZcTPrVXimKdeehqhLBWAlSTqwHAZs27jPMTF0b8/7
 KlAtsP28RrLtTevS3gZdQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:1piiYiSDvN8=;UR5BWpkMGTQTorm3DY2HxIC7v05
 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
 Sy4+6+bJ2CU8Hj2

The Dell XPS 17 L702X does not support I8K_SMM_GET_NOM_SPEED, so
we cannot automatically detect the correct fan multiplier. Add
a manual config entry for this machine to ensure that the fan
speed multiplier is still set to 1.

Reported-by: Pedro Mac Dowell Innecco <pedro@innecco.com>
Closes: https://lore.kernel.org/linux-hwmon/CAMPEZVKJFg4WoA2rDEYX+SGEYkx5h=
fmZtqYztcsXz=3D0-M_vMzQ@mail.gmail.com
Tested-by: Pedro Mac Dowell Innecco <pedro@innecco.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/hwmon/dell-smm-hwmon.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon=
.c
index a6300cfb6abe..96bee3c171b0 100644
=2D-- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1434,6 +1434,14 @@ static const struct dmi_system_id i8k_config_dmi_ta=
ble[] __initconst =3D {
 		},
 		.driver_data =3D (void *)&i8k_config_data[DELL_STUDIO],
 	},
+	{
+		.ident =3D "Dell XPS 17 L702X",
+		.matches =3D {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Dell System XPS L702X"),
+		},
+		.driver_data =3D (void *)&i8k_config_data[DELL_XPS],
+	},
 	{
 		.ident =3D "Dell XPS M140",
 		.matches =3D {
=2D-=20
2.98.0

