Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332763;
	b=icPagBHQrwJyXxvPEBjcR4w3Btep1yIHKriGXg4rz5fSubZJEbDwKH5g6W6XqQ69G5SP
	 j5gf0TIxBE7axpLjkwmZhAXZGKn3gtqIj+NigpdkzjrHaVWKCtLt2T0kI4xB9+UgnKLwz
	 kDe/yh2YvvqZovIZ3v1zY91R7uDIBgzTtiJ7visZFsH1cKf0CAfIqCJFYo/XeH0ckAjpL
	 q6oogt/Ht3hCKmI8qxGYYknMrt8WSqrw/z3us9yYyZW6lA2wbBx/AyhRPRzbAvQPL7j6O
	 WEVERuyzCjglUAcdqtKEHFMONsI85v6BklyUiW8bDPxsPITyYelqerJztWvM0BsVh4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=bvuRWLl1NPQVoyEHLREJGt8XVa0bhAMbmaJv+zkkYz8=;
	b=GzXkyky4SR8m4utUN9gSqHpL2eIOz/DRj+A6qYzibYOfdxr+Vf+DQlquPiVyPwI5Uy8K
	 DeY993B2LE7kw4nltTdhMLj8eQv1gBXtdQaGFQUPQWLhFWLfo4ut7bsEiW2uRz6a43Joc
	 FazpDy2QqwO/JS/Pkay/TOOyT5UYfiS/i8p1MuUAOSC2Ak7cbiaOpLayVTYD7FuFYEyG7
	 PAxyUMOochP6cD7G/fSdAbUXkSKSlBZtKu4XKE7OhS8/TMtluEnUkGZhA8rQBYni4oem9
	 2HRnJ9aHU29UHz6InAd4rYecm9m+XkzGBgCYvypztTbX8p4XV9IP4QNkAnZmYYaH5DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hk7rqOqE;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B46606A699
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 11:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B46606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hk7rqOqE
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso5738535e9.2
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 03:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332758; x=1797937558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bvuRWLl1NPQVoyEHLREJGt8XVa0bhAMbmaJv+zkkYz8=;
        b=Hk7rqOqE/TXRF3ghErB9ZIY07mrp5C8wjcvjSFyBn6x30+YazNAKapxSB4D/4uKNVf
         A5szLHD3mUDkTyhxFWNnOvo9SlqUR4QLG1SjsaZXu8+k1FLyohJYufuBKhysgNl8KETQ
         AYXcLMQ/Z25P5U6rXciklp8WESU8N/GoqUF2vI0WoWfO3v+BtRD6P7OOBUmM72+YIlRf
         Vfy7gfJJfqPdL5PwG2Q+yhxPUvvsH9ZWeqZd2G5oiiiTQNwWaCtfJUOMlCJTt9lQTdfo
         iZSzIx3G4p22fO7ARSYp0bfH62hcligCtF7WT4Xfvx4MiD5WP2Sw3kt8jiwFjLTWv6nt
         z+NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332758; x=1797937558;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bvuRWLl1NPQVoyEHLREJGt8XVa0bhAMbmaJv+zkkYz8=;
        b=tdvEYdZVm3pGKAwXWc+OlgY5RTGWkz5/W4rnEF2QYVzuF1hrdCX6FLASekKqo1AYlq
         TyxgQ0ve4NXDCag5kp9jfPfi26wd/F02uUqPnfALeLFxmy/nB5VdHB7LuwU1rAXfhbPe
         qvF3tp5dDz7f4JDNW6Q24N2Yi+IK3PtDBIz1te/083+G+oXtJNnZDkwhW1TRgw20W2Su
         mPo4VGvYlQ42ub3sQYobjSSZSjJFK+hjE0wL1Lb8E0IhVDYr5Y/p3U1wfhdJWBnN/MHl
         vCwxDlYtOIe53WcVT9AouHCEZXlNMksW1mkvp5RyojL9pnbwuzlPtg/qbsKTx/MWGkw6
         WZ2A==
X-Forwarded-Encrypted: i=1; AL+hErGbZtGnHXfEE3B3+EC5nUbI/UapuoWTo/nZnFYREl0a27oLjeV7TIeH9xMJCJWqiGjZZ0C59z+1ocpebA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEO6pyO5TqO3LdVirfju98Mui4Iwama6voHAXKpoyNVmXCP14I
	7jj8E8QL0KYm+OWsNXa9dvpMxXpnEfnA6t6UpGRnsLMrmQH0vRrob/a4hqoR2BxYXFU=
X-Gm-Gg: AZFdTZfNwxvBUTIuXoEl/c3fexyot8n8086Mic8RXkzzrNEa2TYr5GkuEbba81ECp/d
	6hTYk4pKPMwfidPtsWepY0YD0nGl1oQnz9wi+oejszfmByqdBPTNuwbqBwGjboEi0IfI6HfnZe+
	X5dRLoXa34jnNBh+IHuxC61mxWixxx19I/cTVFFy0KnaZ3M2VM3b45A3OmcOD2MDM109SYExbVK
	DRJr97/qnRdwwulv4zw0nK69hGkmNMiqnfK+AkiUQHLgkKdmzffEBNR6DstUCrzHMZ6dwu7r0h4
	xaNC8Ng4jk4stfK0jTIMhsteDch1sDup20qb08I2X3Nb4xN/zMXHkpfpvvfZA6LRqlGbyLc/M3D
	4XRad6TQMJW1pHnthULhawQpKwn2gvgFFRbUGA09E7sYpJNYsdWkVAeef1RAGGyD5Hguts0od65
	1Frn+HyHl/RxOh02P73HRr68Oh7PTiPm43OYp6ZMOa2XkyOm+6fbWj6CNj9I3mjspfKegwEcEAc
	aAhibjO9VLZokkgFpIdQcVAhyV0il1Xp05T7FtVrRfrxswq2dE47FgW/imGueM4mHEw8spN+tJp
	8LX7hz+3rDB2AFe282AJ/6O99f3ibTY4fL/G+NXZ4fVD6tNTCq1WYpi/kE65rPdYtYa32KSFCpP
	uJKNx67Nw67RcHVellP4etYcP5GcEC0inmExWDdg=
X-Received: by 2002:a05:600c:a44:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd8c4ec555mr31577415e9.26.1797332757667;
        Tue, 15 Dec 2026 03:05:57 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm57191735e9.1.2026.12.15.03.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:57 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	Danilo Krummrich <dakr@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: [PATCH v2 5/9] HID: core: Make driver_data in hid_device_id a union
Date: Tue, 15 Dec 2026 12:05:06 +0100
Message-ID:  <f95cd99543e1f4826736a764d82420eb995efe50.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
References: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=zqMxFbrYW423xOvuUSFV0ywUi2MGAYTYoBwpFpe8o9s=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR7scbkw5NyLHREpGjwXXfdvZw3PlQbAJL8gl PX/ogL/c4KJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe7AAKCRCPgPtYfRL+ Ts9iCACgP6FlOTmn/dgE/QWDRgHRcA2oOpzoRZNs/WOTQo+f5aPore+Db7j3Yym8E3xrnyjG7ix IK/TyYoftlvaruXS5Gds5//dVUsPU1Hf9/Vj/KW6eqtb/PtlTF2OAuMqbb1GkBg0GuPk3SjHax8 +Xwj6sGJIZZO3eN85RIPwMZBDD4Qrgr035hdxerdFIdz4NQ8Mm5KYBoXva1lZAQ2UFNgkbkuwe9 4w8jo+FUp9Py+NAPW3NOjcPnbXzILohk8NQHF4C+13MP/LWylvibnKsHqaubZSzPxULrGDauTGv bA77ZIB5ECpsJsKCsc05+4H0Wwn/aI17i3sNfXX1p4dAFBMP
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With that anonymous union usage of struct hid_device_id is nearly
identical; only initialisation using a list initializer doesn't work
(and there are none of these in the tree).

The upside is that drivers storing a pointer in driver_data can do so
with more type-safety. So usually a missing const is catched by the
compiler. Also less explicit casting is needed.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 include/linux/device-id/hid.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/linux/device-id/hid.h b/include/linux/device-id/hid.h
index e865fc64bf94..e05a8974de4b 100644
--- a/include/linux/device-id/hid.h
+++ b/include/linux/device-id/hid.h
@@ -16,7 +16,10 @@ struct hid_device_id {
 	__u16 group;
 	__u32 vendor;
 	__u32 product;
-	kernel_ulong_t driver_data;
+	union {
+		kernel_ulong_t driver_data;
+		const void *driver_data_ptr;
+	};
 };
 
 #endif /* ifndef LINUX_DEVICE_ID_HID_H */
-- 
2.53.0

