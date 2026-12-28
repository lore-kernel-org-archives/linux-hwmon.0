Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468687;
	b=ku6L25QUq4kism109fQc1OVS4sUUeup1VzJ6+o4JN/Z8nphrOksw4G62UzWQYrrGNlul
	 C7qXTbvFjoBzWhe7aRiy+GXKYY79ekNWvFjIQAFAVpEbPf0iMER/ZzxcJC1DlGiUAtrou
	 2c/mH/uDTs3qbcaUstAKYd9zwS7ksv+7AO2RwFwQAlvjA6ygX7FQeY+q4iZN/QYnRwGEm
	 X7HA5ugh0dh5yzJjChvO6ZFgmh3ukxz+UJ7sxyt2YUEp1yEztgn6+lMvZOkdEHcvLaFYy
	 45pF8JOhUhpdG4B2COqsZNnUWpEha3ZdpX2MOoOfScoUsfLPbKEk5MC4YfobfHNblMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W6gk9uZvCr7ndI65gnV9pkNGHQYvi8fNoJeImKm36HM=;
	b=DpyIgI/woMZ/VpIiW5iMyGeQytFX96UAscWu9R5DKe9gR8JUW2NGRUDP+RFgtgiAhIa5
	 jaYrqMeOSyBxFY4WL0w0v9Vcs7ldehuH5NzWuz9MzdZALbJqSMlZbVkybxxpmR3rHyM8x
	 UGprrQQKtv7xtVl12DMaMSCEQgKfwoYzv+miDwuFV8KIKqubrS9I8xgf+T41RmZKSnf98
	 CWc4HJffxhviMXDTPcPHEOy386vf8Z25NGuV9vtnS9umbUSDmK6BZ6kQ3OR33/4sIjsEO
	 2wf34aHxsKjWAxsBNCI6ogiv58+qFLTYRFa+lYmCnjVv5K0kJT+USCn5YmiWVDeYlRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi8Y4eTD;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73597606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 14:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73597606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi8Y4eTD
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so49495955e9.2
        for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 06:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468686; x=1799073486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6gk9uZvCr7ndI65gnV9pkNGHQYvi8fNoJeImKm36HM=;
        b=vi8Y4eTDP/juniIuSTYr9sDuceCNc3q4F9y8nU6NL4v7S3OcfAvVFVwWlUq/EnCS/a
         jjk7jiZAYVatNaQHJHjRZzOp9OEOR/dJnj4qA3wFaWwgFAITdoQoROWHi3OWSuepPpYi
         R6y7f1cdLH8ejpga9eP4OnJT95JSyYoNWm1orQtp/5Ixi4fv8rLbHlnWEs6qLEp3KCYc
         u0MGcQvEBnjM6CjnRYu/zn+8KMhuAIblMADpGfFUxRYt3X3+jfL6DYvfD9cbyda7FVh1
         3ZfjXPgd91f275hRDkkHDI166lHn+bzRTtbDHDfnflTUWl7G/ynJUitSi0SW2qcqD+Rz
         HJLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468686; x=1799073486;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6gk9uZvCr7ndI65gnV9pkNGHQYvi8fNoJeImKm36HM=;
        b=tXajDBtOKedp7MrdxsCqRLqX3TL0eLKC44Zf/OzR/R9Gmz0tA+hznMSOg4vDiYnAus
         qqfdz+Y+b4X/pUjIBKunpgNtYmM8eMVBm6n09vOKmjWvbmEAZVFgoctYs4PMyJid3hnE
         eI6s1gIrgpFRURMv1AZvKlk2Bl6iMrCYubb0rj1XDKQJHTczvrdHmKX8QseuuUpKfg9f
         D9RSCpssO9W2LcQW1WtGV0xloLSXbP1opY3RfIbk+5jLu9By3BIUycuU6mBy5ygTho+e
         GhXMz09Fv7/o8xzefrt3svgGL1F8C3Gv2QFsTT+0/3qH8jAgg+qOjdrI5QyR/FDyq0Qz
         9GWw==
X-Gm-Message-State: AB4q+uFHofubkV7EZ1FnoprwpbN9GssIxgGNPfTkcoDD17HzPyD4tCYp
	g2uko1Dg6UWank8zIGjzaQY59yx/PPTHYo4mIaGmKO/SbH3M18LzwcUO
X-Gm-Gg: AZFdTZclbsjgEmE5T+trkaSY9ueFIbUj2og9eyRhMUDN6bUGOOQnyuzHJkeNoMO8e40
	gAzksGBFf/nYFr4ttNUtm6k3HoJxpDbGpenPVWVpRmBt3EWWF+G93Ht2Xs6BCT+b1yJGHZ8QWbi
	c7/LOTrcixIpBcijgm+JXmWr1Q0uDZg7pb1t8WjbqDZuOwCWG//FSV0b+7v8bKYhq/YeEENvJ+y
	1yoGHFVk5/F7q01e53y8Urejke8mzPgu4NMPgAZbRrX8LwOn92G3DtW+UJuO73ytTnHZATyK+sf
	68MEFZaPBT5Btb7uAAbBOpS+EV19+INJGY69OnANZIQHhuExqXLRKmXK43tLXJXI7t/5BVif0e8
	C3T45w2MYX5XtyRS9xNCtaqo2gWWPSM3CS2CgFdgWXShb8hWz9MRRjSZo/sNjtIgYOoOYoOeIaQ
	c3m0WriYWc6nKlZif+yg11tOA/utmj8RSaiODK+/72eRF8ePV6BwFp/goqtWNo1JB8FTbQY4j5j
	YMMuJGq3AvyDo49Br4+bpe0Tq8XzLT8ckY/T+pzTDpp9yHH52jLgW3bfv6gXD8Q3qt06sbiWYOz
	iSWT+UfQPFS6ZZbdgU0xwL4hQ1YPe4ZLWTTLBT3mWeqYtngvm7pgsN5iMIUMFCfxf3Bhb4fQ0qf
	BBV+rxrurIMNu6x7Q7wk8U1npbF5xjEmR+mI6vaQWpgF5dLbPmNaKkoFdMQ+NjlwU055bEXyy/T
	u6Xb9TFaRjvO7wJ+F/d+Qva9UeITxOtS3C4GWWqzQkWRot2saKvpnFdg==
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdcf8c0d29mr304765355e9.16.1798468685561;
        Mon, 28 Dec 2026 06:38:05 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm35128959f8f.36.2026.12.28.06.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:38:05 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sergio Melas <sergiomelas@gmail.com>
Subject: [PATCH 0/2] hwmon: (yogafan) Fix Yoga 7 16ARP8 fan count and add Lenovo LOQ/Legion models
Date: Mon, 28 Dec 2026 15:37:53 +0100
Message-ID: <20261228143753.1545747-1-sergiomelas@gmail.com>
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

Hi Guenter, all,

This 2-patch series is based on hwmon-next (cc8579924):

- Patch 1/2 drops the unused second fan channel on Lenovo Yoga 7 16ARP8
  (83BS), similar to commit 50c9c7edca13 for the IdeaPad 3 15ALC6 Ub.
  Checking the service manual showed this model only ships with one
  physical fan.

- Patch 2/2 adds five dual-fan Lenovo LOQ and Legion models (six DMI
  entries, as 82WM is sold both as Legion Pro 5 16ARX8 and Legion R9000P
  ARX8). The paths come from public DSDT/SSDT dumps (linuxhw/ACPI and
  LenovoLegionLinux), checked against hardware manuals/teardowns to make
  sure we only expose real fans (for instance, skipping the unused FASF
  field on the dual-fan Legion 7 15ASH11). No new config structs are
  needed.

Best regards,
Sergio

Sergio Melas (2):
  hwmon: (yogafan) Drop nonexistent second fan on Yoga 7 16ARP8
  hwmon: (yogafan) Add support for additional Lenovo LOQ and Legion
    laptops

 Documentation/hwmon/yogafan.rst | 19 ++++++++++++-
 drivers/hwmon/yogafan.c         | 48 +++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+), 1 deletion(-)

-- 
2.55.0

