Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899320;
	b=Uv/xJOeEq7lsKDQvPFQ6iW4xgZi2B15X1lxBUPaXhYUIyBxW9hIGg/M8ASldYmUpwb9y
	 crx/Y6U6F+wZul4eTRGthtbLXfAbL8LH9Z9MVTJc7iwRMf1J+XAU7MRAjSdKkY2Zyl7nm
	 mTn0opY2SEhAUGKX+CnXvD2n05/SKz9WMFv3Qgyue4wqFEraoJR5JJ1SPM9UhQ8uK+Fud
	 3eGnleLCgjeKX1chY7Pxi8/+pOqtIDUVbc2yPioGCHxDrKy+tHLCo2NljNa5MG4ZPgKWS
	 tEH0ieYHHWKXYp3HuPp+jqt7CErCVNVY5MfY6PytW9WX1Ha3vyMrPW5l25qqZWl2weQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899320;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=HKCYzgOtG6lwUlPC2U95a6K900m6q1MwH+kOkb0VT1k=;
	b=i9Qb20e+BeM9bkyhWTEWyzgSoiqUnfY4jpaeE/lCAWzrlqSrhJyx7HlZmp1RgbaK3VgJ
	 7F25k+ud8DTQqt4uaCpfmEEZWhGkgxUuqlF8FPBXklSBGB1PsAwiuJvHffm91xfYrx3Jl
	 13m6t0f2OQj4Bp4cbMQUqujuWH1hiUzsV2UrczpE6esrVFGoLUNDPJ2X8R81TGS/SDzns
	 43nR3UOjklauEslTOc0YKVFTu15mW+1CmmrEVeb/kJ1KH8LovJZaOSuFCPjAahHfy0ZD5
	 rhyabP2tjSLchS7055T7qHGcKNW9lOIdifNJjF4iwscgxDmIPCyXr+YtuHqcfvECRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bojanowski.me;
	spf=pass smtp.mailfrom=bojanowski.me;
	dkim=pass header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=wIurRPuD;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1BD606A31C;
	Sat, 28 Nov 2026 20:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1BD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=wIurRPuD
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jcMxH45VGzKnBB;
	Sat, 28 Nov 2026 21:55:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bojanowski.me;
	s=MBO0001; t=1795899315;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=HKCYzgOtG6lwUlPC2U95a6K900m6q1MwH+kOkb0VT1k=;
	b=wIurRPuDYOWN9tA0wDNuroXdFSgU07rnDMwwIdxDXoopnf/JzYS7R5bBrJg2YRrNwzdsuo
	wLCjPD54apgmGzC91aeM2hWW03lYQTeNH+4vJs5sH7Cj7E3kzAFANl14c+J4U29Q3gtN6q
	EWwn0xKIlVqqHzNJNVjbkPmG6JM3ezv/yFsW4e+oSYLjasonWS2XTDsaEwGfRvDEIT9QG0
	NhsPCQqjM6LeirA9htbtHTvYomRpOGBpDKdnfinzFqSjfBWRYHpYYgpmArvU2sH3LwL7fw
	6o2sdr62t7iHPb2ABZtHolkuoEtauvlSqDZrhRFtgRnejcIIVjxQ6HU/rZ8xZw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of tomasz@bojanowski.me designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=tomasz@bojanowski.me
From: Tomasz Bojanowski <tomasz@bojanowski.me>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] hwmon: (nct6683) document unload behaviour, report fan step times
Date: Sat, 28 Nov 2026 21:55:09 +0100
Message-ID: <20261128205511.177514-1-tomasz@bojanowski.me>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jcMxH45VGzKnBB

Two small changes for nct6683, based on hwmon-next.

The first one brings the fan control documentation up to date with two
recent changes: fans set to manual mode through the driver return to
automatic mode when the module is unloaded, and the fan curve attributes
only exist on MSI boards with an NCT6687D-R.

The second one reports the step up and step down times the EC applies
between PWM steps on NCT6687D-R, as read-only pwmN_step_up_time and
pwmN_step_down_time.

Tested on an MSI MAG B850M MORTAR WIFI (MS-7E61), EC firmware 0.0 build
03/10/25; the BIOS versions are given in the second patch.

Tomasz Bojanowski (2):
  hwmon: (nct6683) Document manual mode on unload and MSI-only fan
    curves
  hwmon: (nct6683) Report the step up and step down times of NCT6687D-R
    fans

 Documentation/hwmon/nct6683.rst | 12 ++++++---
 drivers/hwmon/nct6683.c         | 44 +++++++++++++++++++++++++++++++--
 2 files changed, 51 insertions(+), 5 deletions(-)


base-commit: 8d0f79f49fb10c9f07fee6720551113272a1812b
-- 
2.56.1

