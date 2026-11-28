Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899323;
	b=hi+x4g3yujGy2b1RGd8KZsxM45fJtP03DaCmkj914eUUElaNSzCUG82UubmhsCtsJIFy
	 jq7ouG+6sybpjaKq9SEI5WMFnHkbiI6nCJVdDRGvoaHMRxphdFUYlI4YktfsWXDX9wVTg
	 8dYYQ2ALtv4/LnVINKAo0rY5YmeZvX/Z2guV8JECjpAY8DmXbNSs1tts1Fkfl4J0gKk9/
	 amUYpq5hP1P0WIzBLrVn2xFC6AB8XCdfk+LZAjQ8PtjFGANWsueTzKSwtp3X8dBlmxotW
	 nXFZ3DpfO2KqFozGo3iA2DKq+dfjNcCPYwZZHX94R0UfH6BC3pLKtTPKGvqZDS23dJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899323;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=A3rtgxlYgTl0NMTmB573BKmO/MOIkTXdmK3P0G9+16g=;
	b=rPBB+YrT1+sGo8FNm5vy/LpXil29F9ONKpq6zaaMiFuhpqVmXHvcJyyeD4eLlu8wtfM5
	 6u2a9B8F9GjO1EAEfEz7x3cqeYeK9aQOf2LQoSVtstGfoEJOIMqZrZzQO8X4S05PRHOFf
	 lMQFuFUP6+G0caspphI3W0RB7aPzanxKzEsqmJb7GHpmQxogO79bDdWqZgTMNRuQ2yrCp
	 F6QfKVAqzqCmorDPPNdGX/zXr4YLG4lqk+jLCD8ADkih4Ia6qErgSUa5SPXJib5KBW3Gh
	 TdvaMthLWazdfz3fXMs9NxgdSm71EeFNgmfyJVfXU3GUAv+FTDGyrqci2Tl1bGhLPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bojanowski.me;
	spf=pass smtp.mailfrom=bojanowski.me;
	dkim=pass header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=kGPbPw79;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A718D606A337;
	Sat, 28 Nov 2026 20:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A718D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=kGPbPw79
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jcMxM4k2FzMlNL;
	Sat, 28 Nov 2026 21:55:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bojanowski.me;
	s=MBO0001; t=1795899319;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A3rtgxlYgTl0NMTmB573BKmO/MOIkTXdmK3P0G9+16g=;
	b=kGPbPw79FNEWXlkOjS8YG4oaxjua9h/dsOQOYHE/VFOGTBNEDYXrYo/UE4Zi5TnOVk2jOy
	XNPGyLTMsObHv7PvAT0CarG6cRPZ+AzRZsfEsGDSfV1YhHD/UuNegdFSqd0AujPo6Pp5fh
	WqJFdKyBPf9ms5CR5VTVYg96QnPx99rRV4OMoHInhdmpeXjbwJunm8b0QqcJrXE0VSNBKu
	DJHYsm0T6JbV/cJHUxxNGW9Vpwmwa4Yiid3CmGGD3JPiuPOc8msSPG4qY69UecrjrhaQYz
	2vw13gpTkGnoom9FgOzgPtkfR6WZYLkcyD5YrPFVTq99DYUUTA2w9D8HxEKFfw==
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
Subject: [PATCH 1/2] hwmon: (nct6683) Document manual mode on unload and MSI-only fan curves
Date: Sat, 28 Nov 2026 21:55:10 +0100
Message-ID: <20261128205511.177514-2-tomasz@bojanowski.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128205511.177514-1-tomasz@bojanowski.me>
References: <20261128205511.177514-1-tomasz@bojanowski.me>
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
X-Rspamd-Queue-Id: 4jcMxM4k2FzMlNL

The fan control documentation has not kept up with two recent changes:

- Fan control was enabled on ASRock boards, which have pwmN_enable but
  no fan curve attributes. The documentation still says that the curve
  of each fan with a pwmN_enable attribute is reported.
- Fans set to manual mode through the driver are now switched back to
  automatic mode when the driver is unloaded. The documentation only
  says that the curves are kept.

Update both.

Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>
---
I used an AI assistant (Claude Code) during development, including for
the test scripts and for comparing the EC register dumps. I reviewed all
of the changes and take responsibility for them.

 Documentation/hwmon/nct6683.rst | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
index 1afdf4788d82..d9ee2b02a26e 100644
--- a/Documentation/hwmon/nct6683.rst
+++ b/Documentation/hwmon/nct6683.rst
@@ -67,10 +67,11 @@ pwmN_enable selects the fan control mode:
   * 2: automatic mode, using the current fan curve
 
 pwmN can only be written in manual mode. Switching to manual mode keeps the
-current duty cycle.
+current duty cycle. Fans which were set to manual mode through the driver
+are switched back to automatic mode when the driver is unloaded.
 
-For each fan with a pwmN_enable attribute, the fan curve is reported with
-the following attributes, if the curve sets a duty cycle:
+On the MSI boards, the fan curve of each fan with a pwmN_enable attribute
+is reported with the following attributes, if the curve sets a duty cycle:
 
   * pwmN_auto_point[1-7]_temp: temperature of the curve point, in
     millidegrees Celsius
-- 
2.56.1

