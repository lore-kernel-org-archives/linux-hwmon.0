Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.43.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626112;
	b=aA04sTtKSH31A7TeCW7W148tm31HlrSYdr2Jb1yweDZGwNmgmqr5+xc2ZR4lEumkXj+g
	 ZOZvQoUQXK3lRDi8wsjHICSEzdCVTCf8S9HMsCDZSFC8VdgbZnZKrsdmzJSZ2fHaF0SJ7
	 8/omMZkH7kEmyZPHo4t4Fqj4NEVH9T+EQ9kivQPNq3iXHed4X0nYUWdbLUUAbT+D/+1lB
	 +Srp8gvOXjdYWRbGTbdgjqZ6RW5I8JMLXr3zxG8mu9tVZYDMVSMkWIFKdr4r8/82TsFZd
	 ftJOXvCF2buFKmSLz0RCQacKyNnvu0FqTsjIsdCC1URNYW8MtX17/SONENb39TVAKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626112;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=x7A5PS/8X9sjIW743C+8HTxj5eZQqGLfbz83jV6aqOc=;
	b=wNW3fqxnwEavsKOxEPVv1pYdTjVQit+4fRWCOZ3oDBGUoCqCsNVi8+bCO5rWR1xvv5HQ
	 FQD0LGvGyMsDn89i9+aNTB9KSEiEk7cbbnlEDOu7gn7GlOcTKQCuv6B/aNv+bQJFoIK4T
	 pRnFCO5aJKZolIwlvUcDUcBt5aoS6bS4MOlBofAReTmvk16dc+LCcC3hfG9YqdeZPw2U/
	 EX+1mR/WS1FlCNKEPY3jIe2+fswJl1yIu5BRcosdAwSHRNzBHGdNbjAyzj2oGXGhCjELF
	 YWq5jY+FK5iTlSmg8d85rQfNUVt6ALJ1RI/L9lBF+JEevUelr/skuDS129ThbUnaiKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=G7vNXBGz;
	arc=none smtp.remote-ip=188.165.43.173
Received: from 6.mo561.mail-out.ovh.net (6.mo561.mail-out.ovh.net [188.165.43.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D208606A335
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D208606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=G7vNXBGz
Received: from director6.ghost.mail-out.ovh.net (unknown [10.110.43.253])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4jjXjy4bglz5xLg
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:48:22 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-rw7nm (unknown [10.108.54.173])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D92478029F;
	Mon,  7 Dec 2026 06:48:21 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.108])
	by ghost-submission-7ccd8bbbb6-rw7nm with ESMTPSA
	id 2B+HIrVWFmtJricAbOUhlQ
	(envelope-from <filip.golas@3mdeb.com>); Mon, 07 Dec 2026 06:48:21 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-108S002b4b8fc78-bff7-4e5a-bfa0-a3393994b7b2,
                    36C03C0CAD89D9D46E7068658BDE17DFAC728EAD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: =?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal.kopec@3mdeb.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
Subject: [PATCH v5 0/3] platform/x86: dasharo-acpi: Add fan control
Date: Mon,  7 Dec 2026 07:48:16 +0100
Message-ID: <20261207064819.1981211-1-filip.golas@3mdeb.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 6248181534351224815
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEankG7i2ef3DC6Zq/Ir4cCtyP4fgOgn7/NFGjigiAgkH+pBkwNtPR+Vb0IIP+E9yjGpmFexlNmo6a5/Hy37LNNLTgRKJbE0MN8Z/+zDyqDThh4uNssEXIy1ngcauTPz94IsxgtTt37oP7CNnA45AJCXBXBuuTmtcer9kkkgHXBs3pYQj+c8FVNCq3d2XJeEblVOjXI9x6eyOjZk8IkFgpoD9DcBQZKFNJXn8+/PFbPzqj3NVCeY4BRrNbiYCglEKQ/XDb8QNC0sbla9mRlcPdYnrTU5nbTKxZfgb6jSyTTec/vtRMmyJRwdtDwnqogrb7ETLBX4OEYWgi1UkIMXzHEZdkkGjhHltMHDsm0DS7X2yulKh0IFAvV4G6NViQm2ZzpraH2ivF9CSJBodAdVcYpdeO7q/4/Zi0FXMrSUlCkLdhUgQIkmH+5VW3PaK5XhoSSmig+1ywsS0HAgEywmlEnnxJxvoom9//FY2WWt3LO5sBevHVdN1EoRvTkyJrpAXrhcizSSqWWzcQJSLE/qc4vnVvBW5JX/m6G19pChT9QkIALcHsXfQVgZvwVW4j8n9FANYLGN2ItO5N/25SBvDfrJScdLs46ZZ6F38a861+uLhA9so04BixRbmw5cr9PL4rYE4Eiwb6l8roE3Oh/7dxYgIA8dM8pT1tcs1eKO7GZsw
DKIM-Signature: a=rsa-sha256; bh=x7A5PS/8X9sjIW743C+8HTxj5eZQqGLfbz83jV6aqOc=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796626102; v=1;
 b=G7vNXBGz7b4Bno7fKR0RYxfhBQ4O7jx6pmIoNLGhL2Cx1oF45FhqiDWIo/CCA/mArkQvvY5A
 xX+wlUMDabDTLwABTT+f5/dhfvAskAvrepeC53hkhNsLCSPNiQE2X5YhvyQN7M7klAOQV0n6wKw
 s8UfS/rb236e11mEJUAtXJsJd+uxHdMKOGaYN5QNuG1iDwtty/yaGfhelyspIcgji7jqkhsw6aP
 RtUsx9NRUFxHoqB+T1K/6J80E7uJi0dA/Pmt93mS5N+rAbqheobPgoUVu7DC1dYouJSsN1m8pvX
 /VS8NPoYhQMlkgLD7BMYAZMCxdUXbdfBO4ijlFXChztLw==

Add the capability to directly control fan PWM and configure the fan
curves. The initial version of the driver only supported monitoring
the fans.

Tested on a NovaCustom V560TU laptop with a pre-release
Dasharo firmware implementing the relevant methods.

Link to v1: https://lore.kernel.org/platform-driver-x86/20261113074347.2301465-1-filip.golas@3mdeb.com/
Link to v2: https://lore.kernel.org/platform-driver-x86/20261123105821.305527-4-filip.golas@3mdeb.com/
Link to v3: https://lore.kernel.org/all/20261127074518.3244152-4-filip.golas@3mdeb.com/
Link to v4: https://lore.kernel.org/platform-driver-x86/20261127084910.3355833-1-filip.golas@3mdeb.com/

Filip Gołaś (3):
  platform/x86: dasharo-acpi: Extract dasharo_call() from
    dasharo_read_channel()
  platform/x86: dasharo-acpi: Add fan mode and PWM write support
  platform/x86: dasharo-acpi: Add EC fan curve support

 drivers/platform/x86/dasharo-acpi.c | 416 +++++++++++++++++++++++++---
 1 file changed, 378 insertions(+), 38 deletions(-)

-- 
2.56.1

