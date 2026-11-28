Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893163;
	b=dLOmqQFd7uzLuNw0RL0Nz32SzPW352xhc6XDV2HPi2mDX62T/qR77jodf1nXK6cZt8By
	 4DVcZ7Hmh0wJW8ZE5EnF8V135S2GfltrcjV9FHwAVODW/wuKKmP73rnn3Q0TwRNxxlBNo
	 huTlSfJznFKlp/H2L80V1AxEKZMXczU8Jur+fqs7j2Xt1hFMByYYxyuBdXWltQDlh1y8U
	 khgzDzONgAxwdT6jw4GC3lVRiieWGnJarbZeb49KscKbzmpC0bYDZZe7jFod9QWmHbDz9
	 uQIifennw6bJD3nJALaVUa7WaU1ru09AUDahLtu0re46TpoiwR+WML/4tr1nfbdHQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dlY467g6C1SUsz6wspwDTzcKBqqdW0H0IaNn+FbSl/0=;
	b=us00K36OqhC1HBWtiXdgD5RKaDN8KydNs2T/ToD61i7NFSXA26jJwRDbQGaYqKDHqJ+q
	 89ghmVgGM9SriD0+RmOmvXCsxR4ArN68inUPEWeXy345e/y7Cafy90iZki2arEJgU+wmS
	 +DPUeLxX1CKXly1oRbvsugK9IWilhYK3FWzJ9ySnlW7eLNKjnnEI4NC7VcN2uyD86tGuL
	 Anz0IyqDLhH1qWC9EeYeG8H8Tx+YSHfRL++xlIAnJR2oYKMJyHedja0Mm0056+5vPyQxl
	 gzNIaUL8VJYBWlvJ+/E2HeBRGeHUHnl3/wYErfTHGvRM+gaIgjB9QyLnXHquF49cpRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fv6uF9iG;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F2C606A321
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 19:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F2C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fv6uF9iG
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4395d31228so1563713266b.1
        for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 11:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795893161; x=1796497961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlY467g6C1SUsz6wspwDTzcKBqqdW0H0IaNn+FbSl/0=;
        b=fv6uF9iGTWwHgQfNF+LKg2sDqb0mj3DCRKfzXeeXIyOH1hv/yP9PVDDydlxR7cnmrU
         fdrk+9MqPX0hxoMfXwGgGedpHeoamO+Ww11IFVpO+VlkJKVxg25tKZO14Qq6Tq53WeP2
         uUSYz6PiKQEYTf5QV5aFeQ9RZdUNAukenI4UlcTWTskDqgnmbBpQClPZ93h7DWgwLuQT
         kgMspAeipx0p0LnHdyXtuJiuknaFmaY0tpjMjnbBKgOyOE02tijaezjjSR41BGZkfQyQ
         kIrb6ikdVFi81SbOYyHHRqkUj8OyrZ+uPnZd1zUIkEbQI+z8Ni8Tnizeoa3o/u4qiE+d
         p3QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893161; x=1796497961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dlY467g6C1SUsz6wspwDTzcKBqqdW0H0IaNn+FbSl/0=;
        b=fVyEfTPjRkY6i4Q0Y4gbJ6qV4tEqRuHovyUBFs2Z4/vh8lcuj1NgyW0efx3Wi8Lj4d
         m8HB3b5nmfLVpWP73iiAqJsEFAKNM51KXDgIILWTSPyYityM9SlIzS8yqMmmwy2MAjED
         i5yheSapODjd881v963SRM//jQugPfUwYmE0h3CuE+dAQoIuoY7X/RykhMGAQc40fyrz
         NUDExafwq++Zl6E3GY7c2hYV1sNR8XrWqLnCn/k3/UqRdP6qRpfPE2K+dIreBxB18siz
         QA0QaByOPiHphRe+RTFpQCp0v8aqDynUPCCTXIbu3wHpwrHbGFtUlSmTDE/jmgwok5ci
         0p6Q==
X-Gm-Message-State: APuU4Z9QZUUqiNglpjKrhyA9NUq9LF/tVrHlb14Ynfd3e1VlvVHxRktU
	kkRd/q3Dm8b0WQ+2JoyCEwqkXSdkYkArADUeKtrLtQVr/hTcg5fpQCYIr4dFUQ==
X-Gm-Gg: AZFdTZfYomVNayNW/P8H6zfZ5PcsckosUXB/nSEmEckHkSByVL4G3K0u3kE/++lcTf3
	6t0gkJD/WsZ/SaUSCcK65HG0ol6wgs40SGHiv9IDLGYUn63VvxwJ4Epe3PNxF5B2KEtDr+bgT4w
	7XlxPN45LHBT6hV6egA5LbHhzEE4l8hdt9OrVI35vtEfoOfjHo2Z5K2mUnQExA/cBNmNi70dnRl
	Gvj/8ZJrfwqrxGopUlunqbavkuQKqHzsqbL3ZriHXFdDJP4RkY1Wy/uhTRrydZwDHgVCMhnwy7J
	O5GFdUu/s/3vimBXjaart93tU42StBHMEv92vmMgjvnMqzOeiW12pegMi1CEYWT/LfeWLLR3AeW
	eY70CM0/rg+tQDM0xbHtGKtIYXvV1u+CZcO5wcWMCbnfvEfyciLUDUkU4XRnP3cqtroZBldOB+n
	e4uCGMWapGfA78RJoAKyeoCGfI65SGqMRTQWgxkttWW2fvrUKSxek3TybB9hRHCOro1UUJ9zSOY
	mJNrTugQAgclMGcG5kmm9N8gDU5ZtXaRzLdtEzl3yvXqutEPF0C20F7m5pAcdmsEb84tKFWDUVy
	l4meX4d4eGNYRvFauB43+40E77PDqaEsjOf8eT4vngCAnW0hRnFNKDad+x14m5McsW6UjX9YZmc
	dB+nEFOHhZE5ug1Z+D7XM+PFzSaZd7qi/9jxj9bbJOocK09ClyDIkYtd8z9DiEcmjrAklTk1Ms0
	5X6A==
X-Received: by 2002:a17:907:6ea8:b0:c4d:4d5b:849b with SMTP id a640c23a62f3a-c513a8069bcmr2635113866b.19.1795893161108;
        Sat, 28 Nov 2026 11:12:41 -0800 (PST)
Received: from mbp-van-jochem-1.home.net (2a02-a457-b6dc-0-6041-c856-6a37-2062.fixed6.kpn.net. [2a02:a457:b6dc:0:6041:c856:6a37:2062])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm985957366b.64.2026.11.28.11.12.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:12:40 -0800 (PST)
From: John den Heijer <jdenheijer74@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: eugene.shalygin@gmail.com,
	linux@roeck-us.net
Subject: [RFC PATCH v2 1/3] hwmon: (asus-ec-sensors) propagate EC read and selector errors
Date: Sat, 28 Nov 2026 20:12:23 +0100
Message-ID: <20261128191225.2990-2-jdenheijer74@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128191225.2990-1-jdenheijer74@gmail.com>
References: <20261128191225.2990-1-jdenheijer74@gmail.com>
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

