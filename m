Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020884;
	b=YT/0CLLjRyS+yS5K7YSaxp83GowK99mgjV3hQPonI0ft2MXJDuQA4/Rrt06jxrDiXS6m
	 1j+9TzZqHQOE/GEMhitLPqrO8KYutYIYOjSIV8ucK4G907wLFypgk+2RCPw0Sj4eTNF6u
	 OhrfzdjanpwefQLLdI8flo53LLOWGDz+Axgkuof31BBuzKKseLGUmC6CNGq08LDDn6BRM
	 TA35dWulH6ekJy6VW+IiNSj4MXa/Dt8Xhckvx393YD0xQn0WMZW4jR7hsy/pN2ove17s9
	 vNsX46OegVbhQLexEYDnxzm+zAJ+l7zC358RECZrk21aBu4CSuGE8lx+4ypbuLz/7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T95QxwZVmfHRKCQU7sQvs3o5YSP1bVTg6WzP23oLQdU=;
	b=cjU7uI5/YlZQ91y7Y/5AC+TWivFiRVpH/sBJKvmqRFB/ckIuse57DA88zQoDZwYWKIYq
	 ynVGwYkOYvKd1jMd8TbngNTmnLbMt4+lxZw46L0dn/EDuO7RAgA75I77X1pydppZyi550
	 W5lUWF3eIwTlF7VG0sUm/cFQHz4RMXm+ZCZSlWBC62JXERjym1d5Y0OY9fPKPJZy2s1Ut
	 Gxqhltb08taPtsnunLWgXJI+VE0bWZKmQPmAdOAmQ6UW6cGvPtXR5khCH8C5y6XRlnU6B
	 Ml0rP4/b3OeaAjT3MX2TOW+lOOFvEVQhb6FSY+O3d5xtjrqd33Rix08PTfVXqkBO09g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiMbmVYr;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606C9606A325
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 20:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606C9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiMbmVYr
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b6202bd035so8128c88.0
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 12:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020883; x=1797625683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T95QxwZVmfHRKCQU7sQvs3o5YSP1bVTg6WzP23oLQdU=;
        b=AiMbmVYrupTnzqge+cnUS9HocNrM7da77e6v8X9jhRoFOwLYTSCahb+g2ZLS9hkRTA
         yjvuh+eP5xYZ08wgqrqbn8hakLXQ6Wszq7m5pQ9zxBrqNZXy2bDwqwiP2xtTTc0SEcTk
         YM7VZsTTVC/tUvoFJ41EOd5hcjsQQgY6ofjL26fGlb2IQvsAhf+Xhrvlacgywjd97x6o
         ZXz56UB7vKmhoXI+ecJG4fWqlcrwAjb2Wo2JrwdcN6Q8bR6rR+b2riX6xqknSNtHkU6j
         eoXuNPI+lLM22Kr+oiCEJ9fYJZGyfyRxmR0ddj0+AIOUmK3OquelHuZWztTZ1euVsz6q
         sm9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020883; x=1797625683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T95QxwZVmfHRKCQU7sQvs3o5YSP1bVTg6WzP23oLQdU=;
        b=pIJd//ZAD+nf3Q5nYPVqaewsj6ItCqmZoUNw3kHO9xhkfEwf8vXaVmkNRkbpQzUdIZ
         hzlgnhhHTMjn4LkuUM0rVL/pZHa5RZHZpmWPiEReDRUGtpEHGIwRnOUJMmpd5LL/P1Hj
         IoE0yIygiezTs6wCwVf+qvkHNiWyCKMyqBTcEa+elOkDfUqbL9u3hlqwJniVWN7QiWlZ
         WJtay//u/3jxOlDZAHUKSLnwpzoiXGK0Pnh7x3agbPVgbOrdw2gTVIMGSTH5tbpW4hTG
         KxfGx5NjBGji6cqt3rN5TGJqFj/wllS8UGXtHRtl4TIEFO5G7LLH4MM1XvnHvc2UtU+C
         3sqQ==
X-Gm-Message-State: APuU4Z/g/HTlZHS0QQeKOLMfTGdYAswiXVX7FUpyOOWFmC546jGvaxGq
	iBjJ3vaW8303GI8iTsxajHZ/zS0AbfRETMtzIqVhZWA91Rgze+ch4Nf7OIda4fvNfMI=
X-Gm-Gg: AZFdTZfdSoY3PeojYLGXwAeJSGQ3hk7jPua3wN7WQHWL+TTYgswvo98Gk5P6pHoUvD4
	VfVJ45E2ijw+Y2+M7ZgGPVPnR1iJ+mTRzfCENWO8ZyPKZGSYMM5LZIzD7QrE+y5k/s9c3TKuocX
	NmmWeq7p1bjNjSImEnbt2Q9p2orcWnp568ySXEN5PiN4noHaPevus+zamZxAvHLvreGzg1A6nOu
	mceeTamg9K9lc4e1CYDcT+IjpNRV9Q1wY1f8faZa7ZxgP6AyE9CGXFhJ++1yumkfyol6UekUwqy
	BW2rt3Tbu88ffknSZyGTav8oD5OA8fIZVv+sXRL3ADHHOo/on+dn+vV1eWwk/Be9fV5Fe3K85QY
	8iwgXEsXU1KoiqZMj0k0ODcZK61gfhUDKLmmTucBLvs2fO6JDHtTOBp5xmmoKzNFdM2tCrWv2SE
	cG+0hd4xR192jdlzRuXZPZQ98VNI0uivI7BXD1eIbMADZwwy0J+wDO2e54PK3IXXgJrOrSLafXi
	Do58xRaYxtS0jTgqvzwYVlt49bTSeCONG2WgQJInAOGxceIxovIBK6RRa9pif0F9seqzy533jZO
	J8f9czrC4+nDSX7igMRPD2G+VP3sNeujg0XyqRDiu+WTDkhJ7Ejiv5CwBfAeFQRNGlDM8l9vGoo
	wOBPSAwrMX4bk2igWcKp1E7FZ+EIjmtPBGM+G76jUbWQgUF7Zh7qf4Ud1ln4X5B5gg1YjFRX/cW
	lyMDhoENZMvg==
X-Received: by 2002:a05:701a:cc88:20b0:1b5:4596:8371 with SMTP id a92af1059eb24-1b620f41935mr78363c88.0.1797020883346;
        Fri, 11 Dec 2026 12:28:03 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204a7ebcsm615056c88.6.2026.12.11.12.28.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:28:03 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] hwmon: (lm93) fix out-of-bounds read of lm93_interval_map
Date: Sat, 12 Dec 2026 01:57:57 +0530
Message-ID: <20261211202757.72180-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

LM93_INTERVAL_FROM_REG() indexes lm93_interval_map[], which has 10
entries, with a 4-bit field of the PROCHOT interval register. A value
of 10 to 15 reads past the table, and prochot1_interval and
prochot2_interval report whatever follows it in kernel memory:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/lm93.c:706:26
  index 11 is out of range for type 'int [10]'

With the register at 0xfb the two files read 1685091679 and 7105653.

Report the longest interval for the values the table does not cover.

Found by running the driver against random register contents with
UBSAN enabled, and checked with the register set to 0xfb: 37200 for
both, and no UBSAN report.

Tested on Linux 6.8 with a simulated chip only, not on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: e46957edfb85 ("hwmon: Add LM93 support")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/hwmon/lm93.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/lm93.c b/drivers/hwmon/lm93.c
index 161a1fdb5..a9f6f994b 100644
--- a/drivers/hwmon/lm93.c
+++ b/drivers/hwmon/lm93.c
@@ -703,7 +703,8 @@ static int lm93_interval_map[10] = {
 
 static int LM93_INTERVAL_FROM_REG(u8 reg)
 {
-	return lm93_interval_map[reg & 0x0f];
+	return lm93_interval_map[min_t(u8, reg & 0x0f,
+				       ARRAY_SIZE(lm93_interval_map) - 1)];
 }
 
 /* round up to nearest match */
-- 
2.55.0

