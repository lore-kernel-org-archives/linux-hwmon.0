Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332747;
	b=HfiLmuP5DXGMqyB9YysqNyvpnBIdwLYp7CaCKDcwwuAUmtO7lbzriMf4JFknzHco/rqS
	 /vfNuMm3iqEHIyTbeQq98ObJraCH3zNIJG1udazwx7JGR2sb45sbxVjLUuohDCLnZwl+4
	 VRLGQEkE5gOxq0CJ9bn9HaXMRH4TyIqKxy9nLzI/SFDSLA9VHzCmF5oDrEjxVwEtaEMFt
	 XlBZ0VG10EQlxg8e30Og+5bcriIYHevI7jN7Bz2tkVvOWE4AtYLNZCqUzWSSlQP0RDZIe
	 ok1QXAOj90rNCLnigO6Bi6jX3TUxrZf/dPESKUpu3UlJ4pItp+t8lpBB2i0cVoHyQdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=cPsBVsvYMG+qT7MkLz5rBm+UNq1RgfgyMU2FKc1oYFU=;
	b=JA8KCJfE+qxETgUbwG+5iI5T/Ky+XGoxYhVlZjq4Gn64kg6DcKjKYCcjJxw7UOVzzYQ1
	 P6dCwWBobulpsGPHnjPmTX9q5K2tr/UwLxfSEcHtNoRgTd+oAD1ehgTFqezBBXJnkHsH7
	 +rNn9KciQonoRPhglKRdF45lAfHz9cetbkDq15W5S/wOvBVkwEHCPTlMNP5oCH4DuDp8u
	 LXifUYS28jElRbJjk3Egs8DZF3PpSEfkVCLDctykc15l0YwvNJzAyhEOstWQXr4dBOiCc
	 mSKUhbqF6wafv4o26zBFpL3YTaOlxEAZQvDQ5yjy9ZBTI1GD0x522vKmrCiYF4EHp7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eUcLPDu5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AA1606A33B
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 11:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AA1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eUcLPDu5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so5195725e9.1
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 03:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332742; x=1797937542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPsBVsvYMG+qT7MkLz5rBm+UNq1RgfgyMU2FKc1oYFU=;
        b=eUcLPDu5rA0sK43/y6PbOwrsTS1Vi+IzZW56NUBDe50rlcO+tf91G1eIc2Bcx9Ju/G
         +ntb6xipk4uKDi1zqOsjMDZ5s5QJDtRpN/DaEmlYjeR91z+bYOArWDA48QKtsu01or3/
         BCobjzUGUGB1/FrCNX+KcdxnoFYnMfRYtlGTrD/MVLPsWfly9nKbpNP1TtlUgj+uERWd
         nDnOvxM8U/omzsAW2Ko4v/SsvUCXhpHRbJkzPbnFn09kVj6RcXrFItVZB86lnCEJDDlj
         cPkq1YfLkk9BzVN8s9tgGi1lMYClxAu4etFYeSw3vEmL2opJLLAqvWomq5v84cK1cpgJ
         aoxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332742; x=1797937542;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cPsBVsvYMG+qT7MkLz5rBm+UNq1RgfgyMU2FKc1oYFU=;
        b=ym3AzB+O86J355bQokPUM5OK9xHVDww/7tOTVMBkB9U6/ojDmG90lxQ5pjd/th1bky
         jyAxE9NYT2JyrCWG1B8SNsIXj1hIx3nRdqzwTEbihoAUOQAJaXZqhfuEWK9sR511coTp
         FgUvoM8iaAPW6YjdO1wxdlKgg4MukQSO8q4Z4E3Lfo6Jv5NaCYh9amWaKVkmdM0A/Tbb
         w+tpyeGOhqbIK+iaUpgT7dRzrkJjMbDZBfduGxhMcqSkF21A99X6mZ1crkPkQ7J45Fl5
         WkJIWcH2KAXM0WERjhalWcdq3TnNCoYptSX1IbfMBAzAm3qbO97IaMDTWUuKTTf7t7n+
         Ozvw==
X-Forwarded-Encrypted: i=1; AL+hErEZEV3rhOC9ERtESJr/EF/QFhJhlU5axRX4Xc0LnkFtXZ0FCJHVRkADL+o2e8T5K+27+prXYhX+tSFe0Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z80owReoWg4wjl6F/aDneDVQMmmJ0m/C6Pyx9Ahe07kowLjaR4l
	zAcW5JhTk4bxvUocYefbpQ8xWjKoiy8EGWiQI8IN3qwcTULLGO5sGoqrXfncF2J0058=
X-Gm-Gg: AZFdTZf+krTjcGvgxnLysJ96DqnUowsmfIJ4fjz53OYeo4Vi8DZ94ikyBJanTDi0IAN
	LcThoQ+13pnWwAoRIJ94JtXrIrsWHy+BPc/EUTmYN3IWKbUUbwgEBNIzNidln/rhNrj/imBZAg2
	T4ZD3fHldZV6HxpzSQ2LPvJ2WUnz3ejLXW51TRnI+OdCjARPlKW9TFLslntVUaLstiUAk6hU10e
	3r5BOXc/XvcK0t6DWnLIFno9tzIFl8WMnbSGlctWhPUJk3jrANDsyFa23Lgf82Lle3/n2DicUCA
	3nhLsL3a7XDnETQIEs83XNl5wsgxcAUQZUeDLalLlCzD/PNCpzukC7z1ZcosryZfPjJmaTfqpso
	aA7XwdX2zvOC/z+aawIKOAxTqLo6+R0jYfxJbd7PgEikLbljCHKkknyXZY5N7n30EwcmV4QGW+U
	JkKcv/aY6ThXR7BzrFyKJ29bMvNYv5FtN3hdDiy9XGxWwaWL7siixllAkLH9GQOKSwQojuw2bdn
	1cJQknc7vSEraIsIUcT8mx8ZPf6slYejDACLmVfG2vZHDBAzeWY1pHVuOPnmD2wl/oW1NkpA9CM
	C/x0823KmhViE3+pDOY1B22vZcXCCKLi4N1HDgm/pnNKYz/IOocZ5PLUWU2hdwI18IQ8kFLhyCt
	ziNNXthToEdsPa1QxeBq2yK1haG1KrcYwEq51PQ==
X-Received: by 2002:a05:600c:a108:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bc38f27146mr129866685e9.3.1797332742105;
        Tue, 15 Dec 2026 03:05:42 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5820sm2689650f8f.27.2026.12.15.03.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:41 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	"Christian A. Ehrhardt" <lk@c--e.de>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Ping Cheng <ping.cheng@wacom.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Aleksa Savic <savicaleksa83@gmail.com>
Subject: [PATCH v2 0/9] HID: Make driver_data in hid_device_id a union
Date: Tue, 15 Dec 2026 12:05:01 +0100
Message-ID: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2314; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=sa5Uq2dveNjc0GIY29I1kZOEgSpgAOpzJsWm2MGYIug=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR7eOEQAWDzJM+38Qm71EmlO5Nx1SO380NEli Pia+cghvuOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe3gAKCRCPgPtYfRL+ Tk7lCACVnZxX31xmNA/GLcKnCP8yrv4+CNOSr5II4pytDJKFJ9GgMur0Qa/SzhwkrBj/SpdiEus BsfsvtJA6cnlVlt8mYDKx+ngZsoV7Vq7OpNuGIFwu1s868yXPJq7dtDMSpFlG7HU7Ix6P+o8eFh i7Jcre9TFNH3sjWfVvYmQ/vBd2xbqq+DAmfSJYLzpSh5T026i657YiHsMP5pGxEayu0HLxrGJWJ z444Y+9vC1HPMw62NPZdvmYYb8Rm/IIs+f4HPcK/RmnKmLmIQMCPDYZpy0Q+/BdCu7FO9qjoSVW 1hCV364WZ0i/ZuwNbOHxXMAFcMVvPZjgSF8V+0B8YyteX3AI
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Hello,

the motivation for this series stays as it was for v1[1]: struct
hid_device_id's .driver_data becomes an anonymous union which makes it
easier to keep data marked const and at the same time reduces casting.

Changes since v1:
 - Rebase to next-20261214 resolving a few trivial conflicts
 - Use .driver_data_ptr in one more place in the wacom driver that I
   missed (and Sashiko catched)

Sashiko pointed out one preexisting issue, that I didn't address here.

The dependencies are as follows:

 - patch #5 (HID: core: Make driver_data in hid_device_id a union)
   depends on patches #1 - #4
 - patches #6 and later (...: Benefit from pointer typed driver_data in
   hid_device_id) depend on patch #5.

I would expect that all but maybe the last patch go in via the HID tree.
I can resend patch #9 to hwmon when its dependencies landed in the
mainline.

Best regards
Uwe

[1] https://lore.kernel.org/lkml/cover.1795589119.git.u.kleine-koenig@baylibre.com

Uwe Kleine-König (9):
  HID: asus: Use designated initializer for hid_device_id
  HID: i2c-hid: Use designated initializer for hid_device_id
  HID: input: Use designated initializer for hid_device_id
  HID: quirks: Use designated initializer for hid_device_id
  HID: core: Make driver_data in hid_device_id a union
  HID: steelseries: Benefit from pointer typed driver_data in
    hid_device_id
  HID: tmff: Benefit from pointer typed driver_data in hid_device_id
  HID: wacom: Benefit from pointer typed driver_data in hid_device_id
  hwmon: (asus_rog_ryujin) Benefit from pointer typed driver_data in
    hid_device_id

 drivers/hid/hid-asus.c                   | 206 +++++++-----
 drivers/hid/hid-input.c                  | 114 ++++---
 drivers/hid/hid-quirks.c                 | 406 +++++++++++------------
 drivers/hid/hid-steelseries-arctis.c     |  41 ++-
 drivers/hid/hid-tmff.c                   |  22 +-
 drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c |   2 +-
 drivers/hid/wacom_sys.c                  |   8 +-
 drivers/hid/wacom_wac.c                  |  10 +-
 drivers/hwmon/asus_rog_ryujin.c          |  14 +-
 include/linux/device-id/hid.h            |   5 +-
 10 files changed, 446 insertions(+), 382 deletions(-)


base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
-- 
2.53.0

