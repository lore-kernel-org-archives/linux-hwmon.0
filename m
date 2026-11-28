Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795896737;
	b=bcxArBQPVhAHNaG7Ek6Ay8PID+DGAOP2d2OSxocRYcpR40av3QkLJxg4YedVzmKobBG3
	 iT5EOvGvnKgeRiJpkXAB20CQXFw1opE0CyPFsjYXaxly2VIO47uAFtfQMFGZBS9pvxKwg
	 5TOev0ohE/InM3pKa0iu+8Qg5sfV3UXOfCAoHoIohxljAWdaXQMSOQuwdelCVd27CVFOy
	 YeHl+58XQFnTE59Ink9IHm5NdIt4tA68JiPQdc1KvXA2jXGaWMBtwulNXmsYsnhHe7/FM
	 95VOMG4k+UrZy2/D2Ek5TvRtP1hPWkxJpEgdMd0uCkQMwhOAKF4S3cRxG+hkL2HRctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rLHuIbPGYbo8AacC8sfDUhjICdq0YeTl5ldb0l/F1Ek=;
	b=eNoetsqq4zuUrPmS/N0h6IuJejqpA//IuDLS3oaJXN0iSrzkZLEHjYBNfaRBjAdGMQnA
	 yuCIyYdkqSROiWrDWuivWSTDrd4ASqIXXhm383cNO1urnsin4TJ8KQqcIfyiPupcLExNX
	 ds7KdeEakJ9RkFHsW0uTsorpgXHZCcnib/3dC/jm/JoIedQHHUNmTEstTH6YXmZGk2xxp
	 WijqHl3SqJ7rbCAx8yVyTqk7Qqm0ul3YfcDhLMuO4BsEJBqkRWCFZXfvF3akRgeR3PRs+
	 voOgIvzvmFCf6dv/FoTb5MEduFvwCKh7ZiirtLDsBHQuJGlyI3iqX46NG/tr4PlZILw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nGfwuxK9;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9193606A31C
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 20:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9193606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nGfwuxK9
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so10116924a12.2
        for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 12:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795896735; x=1796501535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rLHuIbPGYbo8AacC8sfDUhjICdq0YeTl5ldb0l/F1Ek=;
        b=nGfwuxK9quMIJMn+IXjOXok/9PL3fQZbiO8UH8PJ+z7QjkHmsY8+hChkHqauVCQSEA
         2aE2Sur0BncyqNFws9y22mIrVUAB0IhRQwjo5bA7jWZVkGEam8iYg7I8qqspjCudmejQ
         PSYkGhaR68VeNdyil277g98y7QxqzPms4YCKLBAwS3RkGLuueYGKPL4JYQtodVweekoH
         NWvQQZTKOYMAz5xl5V77j1hmVrHZhgz26z8FxSExmfMO/YUEjp6yC+DvWpZH1+LJHo7u
         veX9NdNFuwMbLCDIkiaE6He3+i6hUWSmUOycH/wPFsQOKIMacW9PdDFY8ECr/siqwbzr
         pxxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795896735; x=1796501535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rLHuIbPGYbo8AacC8sfDUhjICdq0YeTl5ldb0l/F1Ek=;
        b=f+CmdPRwgXmvNckfNB4AqB3phhHgbh7SAy/FlINulOkYISusf6/dQqG14APAsN1wT0
         Vqh/WlvXGGcLdJB7MJmccS/EPVmYITHM7OWiNwD7nLp0D7YhoPYLuoD5L39Sh0PSB3QI
         ObDcf1RDsq23wNJ/QTwGOTEC1EhTeM52uHNRwUILKnBSdhlEsg8ybWUoUboJHPUVCB3/
         nchiJ+s7/fZz08d2a1ueGa9MlxRxqX/ajcHAvVWwNef6CZLv2I1gL4QZuHDpsVhpDzd8
         G1/8tQt7B966CX1exakyLwIZorcaahRi2BjNjFeIunO1i3V5tzdYX/bi3UixzzBOy7+e
         qdVA==
X-Gm-Message-State: APuU4Z/Ab4FRsIsb+60mxgMOSu2XcJI6RR3ncUZwe7NEp+lX9/FbSh/E
	pcrn0MrnmJu4qUnxJtEBtw607hS4mC1GnSu+ecdD+UEZo5yHvOFjVEd7lgbjgg==
X-Gm-Gg: AZFdTZeVJ7XOlqXLiBLJaJdt0kS3bzh4v3Zm/NhUtSVbsuxTVxt4fA13zX9ClLzQO01
	JGJ54By0XfH+UnBRnGUmT8yO270YObUA4iScFvEZyARWf6bmWQpMFqLI7+DlrJHVY+P1a2l+B90
	WYqM0o/wj+FuyMMCygSbRYyugT9Pku9+ds5rv8O1Ujw21wIx+n93Baq8sYKfbaF84vrcSK/U3l7
	aUMa9QLvDGOqAY1YLyn3eRu3qfUItGQ34FLXZo+z4PV8deBbXtBmcKdwMEUY6b9alPJvyGuaXc/
	rFORVdhfQBea9RQpCGeuMtapxlV4Fuz5XwOxaoOL47WEhdeP9qlFcdoxMx8SWm+tBqkv9+OlsoB
	hJ5Ydd9BRXNSXVQlbjHYvyC9TCa75jPzU4yneM/ordt4kKbuXcVUjeOL2WgVOYTtiyqMRcZQDex
	3v355TOyb6mOCp6aQu1XZxC1J0ZD9Puq8Grzde1vRd9gMvnpTbeZU2xTEmH0JyJ8BdqH45HSPfS
	8TWDpeTtnaTEQKPj3uWQNtRH7Nak9dXIFDS0pl9ldZGIGojBSBNXNoXhA5AFpWXRnrFrRUPD8HE
	mvTDEJJu3wXcSsqCv0ligN4eiN8ea2FleZBzpO9zmgC4y24WcttEv1xEONB5kkJDb7Tx459tkjN
	1VhYk6nx6nr087JPT/Ofc+uFBNek8CH83joAECl3eUWLqxNDMF8zEp5P3
X-Received: by 2002:a05:6402:210e:b0:6b8:50e:3bb0 with SMTP id 4fb4d7f45d1cf-6ba37ec6490mr21625636a12.43.1795896735211;
        Sat, 28 Nov 2026 12:12:15 -0800 (PST)
Received: from mbp-van-jochem-1.home.net (2a02-a457-b6dc-0-64e1-3bb4-11f7-5522.fixed6.kpn.net. [2a02:a457:b6dc:0:64e1:3bb4:11f7:5522])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37108c8esm12640243a12.31.2026.11.28.12.12.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 12:12:14 -0800 (PST)
From: John den Heijer <jdenheijer74@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: eugene.shalygin@gmail.com,
	linux@roeck-us.net
Subject: [RFC PATCH v3 1/3] hwmon: (asus-ec-sensors) propagate EC read and selector errors
Date: Sat, 28 Nov 2026 21:09:50 +0100
Message-ID: <20261128200952.2935-2-jdenheijer74@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128200952.2935-1-jdenheijer74@gmail.com>
References: <20261128200952.2935-1-jdenheijer74@gmail.com>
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

On an EC or selector failure, asus_ec_block_read() can continue with a
partial buffer. A successful final bank restore then reports success,
so update_ec_sensors() publishes stale bytes.

Propagate the first error. Attempt selector restoration in its bank,
then restore the original bank. A failed restore also rejects the
update. This changes the failure path for all supported boards.

Fixes: d0ddfd241e57 ("hwmon: (asus-ec-sensors) add driver for ASUS EC")
Fixes: daa4896813b2 ("hwmon: (asus-ec-sensors) add fan extension card fans =
for MAXIMUS IX EXTREME")
Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
---
 drivers/hwmon/asus-ec-sensors.c | 39 ++++++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensor=
s.c
index d0c01b825..6e06256a5 100644
--- a/drivers/hwmon/asus-ec-sensors.c
+++ b/drivers/hwmon/asus-ec-sensors.c
@@ -1309,7 +1309,7 @@ static int asus_ec_bank_switch(u8 bank, u8 *old)
 static int asus_ec_block_read(const struct device *dev,
 			      struct ec_sensors_data *ec)
 {
-	int ireg, ibank, status;
+	int ireg, ibank, status, restore_status;
 	u8 bank, reg_bank, prev_bank, select, prev_select;
 	bool select_saved;
=20
@@ -1330,7 +1330,8 @@ static int asus_ec_block_read(const struct device *de=
v,
 	for (ibank =3D 0; ibank < ec->nr_banks; ibank++) {
 		if (bank !=3D ec->banks[ibank]) {
 			bank =3D ec->banks[ibank];
-			if (asus_ec_bank_switch(bank, NULL)) {
+			status =3D asus_ec_bank_switch(bank, NULL);
+			if (status) {
 				dev_warn(dev, "EC bank switch to %d failed",
 					 bank);
 				break;
@@ -1345,24 +1346,36 @@ static int asus_ec_block_read(const struct device *=
dev,
 			select =3D register_select(ec->registers[ireg]);
 			if (select) {
 				if (!select_saved) {
-					if (ec_read(ASUS_EC_SELECT_REGISTER,
-						    &prev_select))
-						continue;
+					status =3D ec_read(ASUS_EC_SELECT_REGISTER,
+							 &prev_select);
+					if (status)
+						goto restore_select;
 					select_saved =3D true;
 				}
-				if (ec_write(ASUS_EC_SELECT_REGISTER, select))
-					continue;
+				status =3D ec_write(ASUS_EC_SELECT_REGISTER, select);
+				if (status)
+					goto restore_select;
 			}
-			ec_read(register_index(ec->registers[ireg]),
-				ec->read_buffer + ireg);
+			status =3D ec_read(register_index(ec->registers[ireg]),
+					 ec->read_buffer + ireg);
+			if (status)
+				goto restore_select;
 		}
+restore_select:
 		/* restore the selector while still in its bank */
-		if (select_saved &&
-		    ec_write(ASUS_EC_SELECT_REGISTER, prev_select))
-			dev_warn(dev, "EC selector restore failed");
+		if (select_saved) {
+			restore_status =3D ec_write(ASUS_EC_SELECT_REGISTER,
+						  prev_select);
+			if (!status)
+				status =3D restore_status;
+		}
+		if (status)
+			break;
 	}
=20
-	status =3D asus_ec_bank_switch(prev_bank, NULL);
+	restore_status =3D asus_ec_bank_switch(prev_bank, NULL);
+	if (!status)
+		status =3D restore_status;
 	return status;
 }
=20
--=20
2.54.0 (Apple Git-157)

